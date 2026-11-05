.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV29CTaskSimplePlayHandSignalAnim:byte
public _ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb
.text segment byte public use32 'CODE'
_ZN29CTaskSimplePlayHandSignalAnimC2E11AnimationIdfhb:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 014h]
mov dl, byte ptr [esi + 0Ch]
and cl, 1
shl cl, 2
and dl, 0F8h
or cl, dl
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], cl
mov ecx, dword ptr [esp + 8]
xor eax, eax
mov dword ptr [esi + 010h], ecx
cmp byte ptr [esp + 010h], al
mov dword ptr [esi + 8], eax
setne cl
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi], offset _ZTV29CTaskSimplePlayHandSignalAnim
mov dword ptr [esi + 014h], edx
mov byte ptr [esi + 018h], cl
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h
.text ends
end
