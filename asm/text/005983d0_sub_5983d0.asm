.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c10IsPtInsideEP5RwV3dfff:near
public sub_5983d0
public loc_5983e2
public loc_5983e7
public loc_5983fd
public loc_59840d
public loc_598416
.text segment byte public use32 'CODE'
sub_5983d0:
push ebx
mov ebx, dword ptr [ecx + 0428Ch]
test ebx, ebx
push ebp
push esi
push edi
je short loc_59840d
mov ebp, dword ptr [esp + 014h]
loc_5983e2:
xor esi, esi
lea edi, [ebx + 010h]
loc_5983e7:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5983fd
push 0
push 0
push 0
push ebp
call near ptr _ZN10Interior_c10IsPtInsideEP5RwV3dfff
test al, al
jne short loc_598416
loc_5983fd:
inc esi
add edi, 4
cmp esi, 8
jl short loc_5983e7
mov ebx, dword ptr [ebx + 4]
test ebx, ebx
jne short loc_5983e2
loc_59840d:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
loc_598416:
mov eax, dword ptr [ebx + esi*4 + 010h]
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
