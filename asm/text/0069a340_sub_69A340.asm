.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _sub_601CC0:near
public _sub_69A340
public loc_69a351
public loc_69a381
public loc_69a39d
.text segment byte public use32 'CODE'
_sub_69A340:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
push edi
mov dword ptr [esi], 0
xor edi, edi
loc_69a351:
push edi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_69a381
mov ecx, dword ptr [eax + 047Ch]
call near ptr _sub_601CC0
test eax, eax
jne short loc_69a381
push edi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov ecx, dword ptr [esi]
cmp ecx, 01Eh
jge short loc_69a381
mov dword ptr [esi + ecx*4 + 4], eax
inc dword ptr [esi]
loc_69a381:
inc edi
cmp edi, 7
jl short loc_69a351
mov eax, dword ptr [esi]
cmp eax, 01Eh
jge short loc_69a39d
mov ecx, 01Eh
lea edi, [esi + eax*4 + 4]
sub ecx, eax
xor eax, eax
rep stosd
loc_69a39d:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
