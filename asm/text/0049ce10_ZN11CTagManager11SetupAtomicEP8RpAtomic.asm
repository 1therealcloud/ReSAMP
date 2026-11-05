.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict:near
extern unk_a9ad78:byte
public _ZN11CTagManager11SetupAtomicEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN11CTagManager11SetupAtomicEP8RpAtomic:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 018h]
mov edx, dword ptr [eax + 020h]
mov edx, dword ptr [edx + 4]
push esi
mov esi, dword ptr ds:[unk_a9ad78]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [eax + 8]
or edx, 040h
push 0
push ecx
mov dword ptr [eax + 8], edx
call near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
add esp, 8
pop esi
ret
db 090h,090h,090h
.text ends
end
