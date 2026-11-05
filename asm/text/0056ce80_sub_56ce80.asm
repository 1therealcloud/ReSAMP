.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public sub_56ce80
public loc_56cea0
public loc_56ceb2
public loc_56ced5
public loc_56ced6
.text segment byte public use32 'CODE'
sub_56ce80:
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 8]
cmp byte ptr [ecx + 0484h], 2
je short loc_56ced6
mov eax, dword ptr [ecx + 046Ch]
test eax, eax
jns short loc_56ced6
push esi
xor edx, edx
or esi, 0FFFFFFFFh
loc_56cea0:
mov eax, dword ptr [edi + edx*8]
cmp eax, ecx
je short loc_56ced5
test eax, eax
jne short loc_56ceb2
cmp esi, -1
jne short loc_56ceb2
mov esi, edx
loc_56ceb2:
inc edx
cmp edx, 010h
jl short loc_56cea0
cmp esi, -1
je short loc_56ced5
lea eax, [edi + esi*8]
pop esi
mov dword ptr [eax], ecx
mov byte ptr [eax + 4], 0
mov byte ptr [eax + 5], 0
pop edi
mov dword ptr [esp + 4], eax
jmp near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_56ced5:
pop esi
loc_56ced6:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
