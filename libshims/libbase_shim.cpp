//
// SPDX-FileCopyrightText: The LineageOS Project
// SPDX-License-Identifier: Apache-2.0
//
// Provides android::base::Trim(const std::string&) removed from Android 15 libbase.so
// Symbol: _ZN7android4base4TrimERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE
//

#include <cctype>
#include <string>

namespace android {
namespace base {

std::string Trim(const std::string& s) {
    if (s.empty()) {
        return {};
    }
    const char* start = s.data();
    const char* end = start + s.size();
    while (start < end && std::isspace(static_cast<unsigned char>(*start))) {
        ++start;
    }
    while (end > start && std::isspace(static_cast<unsigned char>(*(end - 1)))) {
        --end;
    }
    return std::string(start, static_cast<size_t>(end - start));
}

}  // namespace base
}  // namespace android
