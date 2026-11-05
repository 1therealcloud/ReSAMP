.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleRunNamedAnim@@6B@:byte
extern _ZN15CTaskSimpleAnimC2Eb:near
public CTaskSimpleRunNamedAnim__ctor_0
.text segment byte public use32 'CODE'
CTaskSimpleRunNamedAnim__ctor_0:
push ebx
push esi
xor ebx, ebx
push ebx
mov esi, ecx
call near ptr _ZN15CTaskSimpleAnimC2Eb
mov dword ptr [esi], offset ??_7CTaskSimpleRunNamedAnim@@6B@
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov byte ptr [esi + 04Ch], bl
mov byte ptr [esi + 04Dh], bl
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
