fn main() {
    println!("cargo:rerun-if-env-changed=KAZE_RELEASE_VERSION");
    println!("cargo:rerun-if-changed=../app/windows/runner/resources/app_icon.ico");
    let package = env!("CARGO_PKG_VERSION");
    let version = std::env::var("KAZE_RELEASE_VERSION").unwrap_or_else(|_| package.into());
    assert_eq!(
        version.split('-').next(),
        Some(package),
        "CLI package and release versions differ"
    );
    println!("cargo:rustc-env=KAZE_CLI_VERSION={version}");

    // VERSIONINFO metadata for the Windows exe, mirroring app/windows/runner/Runner.rc.
    // Code signing expects ProductName/ProductVersion on all signed binaries.
    if std::env::var_os("CARGO_CFG_WINDOWS").is_some() {
        let mut res = winresource::WindowsResource::new();
        res.set("ProductName", "Cedarflake Kaze");
        res.set("ProductVersion", &version);
        res.set("FileVersion", &version);
        res.set_icon("../app/windows/runner/resources/app_icon.ico");
        res.set("FileDescription", "Cedarflake Kaze CLI");
        res.set("CompanyName", "Cedarflake");
        res.set("OriginalFilename", "kaze-cli.exe");
        res.set("InternalName", "kaze-cli");
        res.set("LegalCopyright", "Copyright (C) 2022-2026 Tien Nam Do");
        res.compile().expect("failed to compile Windows resources");
    }
}
