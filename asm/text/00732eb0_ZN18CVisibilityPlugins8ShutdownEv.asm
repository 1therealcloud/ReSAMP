.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern unk_c880c0:byte
extern unk_c88118:byte
extern unk_c88170:byte
extern unk_c881c8:byte
extern unk_c88220:byte
extern unk_c88254:byte
public _ZN18CVisibilityPlugins8ShutdownEv
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins8ShutdownEv:
mov eax, dword ptr ds:[unk_c880c0]
push esi
push eax
call near ptr _ZdaPv
mov ecx, dword ptr ds:[unk_c88118]
xor esi, esi
push ecx
mov dword ptr ds:[unk_c880c0], esi
call near ptr _ZdaPv
mov edx, dword ptr ds:[unk_c88170]
push edx
mov dword ptr ds:[unk_c88118], esi
call near ptr _ZdaPv
mov eax, dword ptr ds:[unk_c881c8]
push eax
mov dword ptr ds:[unk_c88170], esi
call near ptr _ZdaPv
mov ecx, dword ptr ds:[unk_c88220]
push ecx
mov dword ptr ds:[unk_c881c8], esi
call near ptr _ZdaPv
mov edx, dword ptr ds:[unk_c88254]
push edx
mov dword ptr ds:[unk_c88220], esi
call near ptr _ZdaPv
add esp, 018h
mov dword ptr ds:[unk_c88254], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
