.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_602960
public loc_602970
public loc_602982
public loc_6029a0
public loc_6029b3
.text segment byte public use32 'CODE'
sub_602960:
push ebx
mov ebx, ecx
mov ecx, dword ptr [esp + 8]
push esi
xor esi, esi
mov eax, ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_602970:
cmp eax, ecx
je short loc_602982
inc esi
add eax, 0Ch
cmp esi, 8
jl short loc_602970
pop esi
pop ebx
ret 4
loc_602982:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
push edi
lea edi, [eax + 8]
mov dword ptr [eax + 4], 0
je short loc_6029a0
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_6029a0:
movsx eax, byte ptr [ebx + 0154h]
cmp eax, esi
pop edi
jne short loc_6029b3
mov byte ptr [ebx + 0154h], 0FFh
loc_6029b3:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
