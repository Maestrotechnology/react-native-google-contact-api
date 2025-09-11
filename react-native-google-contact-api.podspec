require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))
folly_compiler_flags = '-DFOLLY_NO_CONFIG -DFOLLY_MOBILE=1 -DFOLLY_USE_LIBCPP=1 -Wno-comma -Wno-shorten-64-to-32'

Pod::Spec.new do |s|
  s.name         = "react-native-google-contact-api"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => "11.0" }
  s.source       = { :git => "https://github.com/Maestrotechnology/react-native-google-contact-api.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm}"

# --- Google & Auth dependencies ---
s.dependency "GoogleSignIn", "~> 8.0"                # any 8.x
s.dependency "AppAuth", "~> 1.7"                     # any 1.7.x
s.dependency "GTMSessionFetcher/Core", "~> 3.0"      # any 3.x
s.dependency "GTMAppAuth", ">= 4.1.1", "< 5.0"       # match RNGoogleSignin


  # Enable modules and fix header search paths
  s.pod_target_xcconfig = {
    "HEADER_SEARCH_PATHS" => "\"$(PODS_ROOT)/GTMAppAuth\" \"$(PODS_ROOT)/GTMSessionFetcher\" \"$(PODS_ROOT)/AppAuth\" \"$(PODS_TARGET_SRCROOT)\" \"$(PODS_TARGET_SRCROOT)/ios\"",
    "CLANG_ENABLE_MODULES" => "YES",
    "CLANG_ENABLE_OBJC_WEAK" => "YES",
    "DEFINES_MODULE" => "YES"
  }

  if respond_to?(:install_modules_dependencies, true)
    install_modules_dependencies(s)
  else
    s.dependency "React-Core"

    if ENV['RCT_NEW_ARCH_ENABLED'] == '1' then
      s.compiler_flags = folly_compiler_flags + " -DRCT_NEW_ARCH_ENABLED=1"
      # s.pod_target_xcconfig    = {
      #   "HEADER_SEARCH_PATHS" => "\"$(PODS_ROOT)/boost\" \"$(PODS_ROOT)/GTMAppAuth\" \"$(PODS_ROOT)/GTMSessionFetcher\" \"$(PODS_TARGET_SRCROOT)\"",
      #   "OTHER_CPLUSPLUSFLAGS" => "-DFOLLY_NO_CONFIG -DFOLLY_MOBILE=1 -DFOLLY_USE_LIBCPP=1",
      #   "CLANG_CXX_LANGUAGE_STANDARD" => "c++17",
      #   "CLANG_ENABLE_MODULES" => "YES",
      #   "DEFINES_MODULE" => "YES"
      # }
      s.pod_target_xcconfig = {
  "HEADER_SEARCH_PATHS" => "\"$(PODS_ROOT)/Headers/Public/GTMAppAuth\" \"$(PODS_ROOT)/Headers/Public/GTMSessionFetcher\" \"$(PODS_ROOT)/Headers/Public/AppAuth\" \"$(PODS_TARGET_SRCROOT)\" \"$(PODS_TARGET_SRCROOT)/ios\"",
  "CLANG_ENABLE_MODULES" => "YES",
  "CLANG_ENABLE_OBJC_WEAK" => "YES",
  "DEFINES_MODULE" => "YES"
}
      s.dependency "React-Codegen"
      s.dependency "RCT-Folly"
      s.dependency "RCTRequired"
      s.dependency "RCTTypeSafety"
      s.dependency "ReactCommon/turbomodule/core"
    end
  end
end