.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeLibrary@4:byte
extern _wmvcoreLoaded:byte
extern hWmvcore:byte
public _unloadWmvcore
public loc_502c0f
.text segment byte public use32 'CODE'
_unloadWmvcore:
mov eax, dword ptr ds:[_wmvcoreLoaded]
test eax, eax
je short loc_502c0f
mov eax, dword ptr ds:[hWmvcore]
push eax
call dword ptr ds:[__imp__FreeLibrary@4]
mov dword ptr ds:[_wmvcoreLoaded], 0
loc_502c0f:
ret
.text ends
end
