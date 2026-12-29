// Minimal C shim for legacy MT6768 hwcomposer.mt6768.so referencing
// unmangled SetTaskProfiles (removed/mangled in Android 15 libprocessgroup.so).
int SetTaskProfiles(int tid, const void* profiles, int use_cgroup2) {
    (void)tid;
    (void)profiles;
    (void)use_cgroup2;
    return 1;
}
