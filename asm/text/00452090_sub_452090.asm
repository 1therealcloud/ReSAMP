.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern sub_44d230:near
extern sub_44fa30:near
public sub_452090
public loc_45209f
public loc_452102
public loc_452111
public loc_452129
public loc_45213b
.text segment byte public use32 'CODE'
sub_452090:
sub esp, 010h
push ebx
push esi
push edi
lea eax, [esp + 0Ch]
mov edx, 4
loc_45209f:
mov word ptr [eax], 0FFFFh
add eax, 4
dec edx
jne short loc_45209f
mov eax, dword ptr [esp + 034h]
push 1
push 0
push 0
push eax
push 0497423FEh
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 038h]
push 4
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [eax + 8], edx
call near ptr sub_44fa30
mov ebx, dword ptr [esp + 0Ch]
cmp bx, -1
jne short loc_452102
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
mov word ptr [eax], bx
mov word ptr [ecx], bx
pop edi
pop esi
pop ebx
add esp, 010h
ret 018h
loc_452102:
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [edx], ebx
mov edi, 1
lea esi, [esp + 010h]
loc_452111:
cmp word ptr [esi], -1
je short loc_452129
mov eax, dword ptr [esi]
push eax
push ebx
mov ecx, offset ThePaths
call near ptr sub_44d230
test al, al
je short loc_45213b
loc_452129:
inc edi
add esi, 4
cmp edi, 4
jl short loc_452111
pop edi
pop esi
pop ebx
add esp, 010h
ret 018h
loc_45213b:
mov ecx, dword ptr [esp + edi*4 + 0Ch]
mov edx, dword ptr [esp + 030h]
pop edi
pop esi
mov dword ptr [edx], ecx
pop ebx
add esp, 010h
ret 018h
db 0E2h,0FAh,0FFh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h
.text ends
end
