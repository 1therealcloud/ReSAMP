.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gta_empty_string:byte
extern sub_670a70:near
extern sub_670b00:near
public CTaskComplexFollowPatrolRoute__m20
public loc_670db1
public loc_670de7
public loc_670dfb
public loc_670dff
.text segment byte public use32 'CODE'
CTaskComplexFollowPatrolRoute__m20:
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Ah
je short loc_670dff
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0C8h
jne short loc_670db1
push 0516h
mov ecx, ebx
call near ptr sub_670b00
pop ebx
ret 4
loc_670db1:
mov ecx, dword ptr [ebx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0191h
je short loc_670dfb
movsx eax, word ptr [ebx + 012h]
mov edx, dword ptr [ebx + 01Ch]
push esi
lea ecx, [eax + eax*4]
push edi
lea esi, [edx + ecx*8 + 4]
mov edi, offset gta_empty_string
mov ecx, 1
xor eax, eax
repe cmpsb
pop edi
pop esi
je short loc_670de7
sbb eax, eax
sbb eax, -1
loc_670de7:
test eax, eax
je short loc_670dfb
push 0191h
mov ecx, ebx
call near ptr sub_670b00
pop ebx
ret 4
loc_670dfb:
inc word ptr [ebx + 012h]
loc_670dff:
mov ecx, ebx
call near ptr sub_670a70
push eax
mov ecx, ebx
call near ptr sub_670b00
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
