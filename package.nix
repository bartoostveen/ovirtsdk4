{
  lib,
  python314Packages,
  nix-update-script,
  pkg-config,
  libxml2,
  cacert,
}:

let
  src = lib.sourceFilesBySuffices ./. [
    ".c"
    ".h"
    ".py"
    ".toml"
    ".crt"
    ".key"
  ];

  python3Packages = python314Packages;
in
python3Packages.buildPythonPackage {
  pname = "ovirtsdk4";
  version = ("${src}/pyproject.toml" |> builtins.readFile |> fromTOML).project.version;

  pyproject = true;

  inherit src;

  build-system = [
    python3Packages.setuptools
  ];

  dependencies = [
    python3Packages.pycurl
  ];

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    libxml2
  ];

  nativeCheckInputs = [
    python3Packages.pytestCheckHook
    cacert
  ];

  disabledTestPaths = [
    "tests/test_cluster_service.py::ClusterServiceTest::test_get_cluster_by_id"
    "tests/test_cluster_service.py::ClusterServiceTest::test_get_list_of_clusters"
    "tests/test_cluster_service.py::ClusterServiceTest::test_get_list_of_clusters_with_search"
    "tests/test_connection_create.py::ConnectionCreateTest::test_kerberos_auth"
    "tests/test_connection_create.py::ConnectionCreateTest::test_secure_mode_with_ca"
    "tests/test_connection_create.py::ConnectionCreateTest::test_valid_header"
    "tests/test_datacenter_service.py::DataCenterServiceTest::test_get_data_center_by_id"
    "tests/test_datacenter_service.py::DataCenterServiceTest::test_get_list_of_data_centers"
    "tests/test_datacenter_service.py::DataCenterServiceTest::test_get_list_of_data_centers_with_search"
    "tests/test_invalid_authentication.py::InvalidAuthTest::test_invalid_credentials_oauth"
    "tests/test_invalid_authentication.py::InvalidAuthTest::test_invalid_credentials_openid"
    "tests/test_iscsi_discover.py::IscsiDiscoverTest::test_action_parameters"
    "tests/test_setupnetworks.py::SetupNetworksTest::test_action_parameters"
    "tests/test_storage_domain_service.py::StorageDomainServiceTest::test_get_list_of_storage_domains"
    "tests/test_storage_domain_service.py::StorageDomainServiceTest::test_get_list_of_storage_domains_with_search"
    "tests/test_storage_domain_service.py::StorageDomainServiceTest::test_get_storage_domain_by_id"
    "tests/test_vm_service.py::VmServiceTest::test_404_error_is_raise_when_vm_dont_exist"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_from_scratch_with_clone_and_clone_permissions_parameters"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_from_scratch_with_clone_parameter"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_clone_and_clone_permissions_parameters"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_clone_parameter"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_custom_header"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_custom_parameter"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_global_header"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_global_header_overridden"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_two_custom_headers"
    "tests/test_vm_service.py::VmServiceTest::test_add_vm_with_two_custom_parameters"
    "tests/test_vm_service.py::VmServiceTest::test_error_code_is_returned_in_exception"
    "tests/test_vm_service.py::VmServiceTest::test_get_list_of_storage_domains_with_search"
    "tests/test_vm_service.py::VmServiceTest::test_get_list_of_vms"
    "tests/test_vm_service.py::VmServiceTest::test_get_vm_by_id"
    "tests/test_vm_service.py::VmServiceTest::test_response_200_not_raise_exception"
    "tests/test_vm_service.py::VmServiceTest::test_response_201_not_raise_exception"
    "tests/test_vm_service.py::VmServiceTest::test_response_202_not_raise_exception"
    "tests/test_vm_service.py::VmServiceTest::test_start_vm_with_global_header"
    "tests/test_vm_service.py::VmServiceTest::test_start_with_custom_header"
    "tests/test_vm_service.py::VmServiceTest::test_start_with_custom_parameter"
    "tests/test_vm_service.py::VmServiceTest::test_start_with_two_custom_headers"
    "tests/test_vm_service.py::VmServiceTest::test_start_with_two_custom_parameters"
    "tests/test_vm_service.py::VmServiceTest::test_the_server_return_fault_without_action_it_raises_error"
    "tests/test_vm_service.py::VmServiceTest::test_when_the_server_return_fault_it_raises_error_with_fault"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Python SDK for oVirt Engine API";
    homepage = "https://git.bartoostveen.nl/bart/ovirtsdk4";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ bartoostveen ];
    platforms = lib.platforms.all;
  };
}
