.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public CTaskComplexTrackEntity__m24
public loc_65f728
public loc_65f736
public loc_65f744
public loc_65f74b
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__m24:
fld dword ptr [ecx + 03Ch]
mov edx, dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_65f74b
mov eax, dword ptr [edx + 0534h]
cmp eax, 1
jne short loc_65f728
mov dword ptr [ecx + 03Ch], 0
jmp short loc_65f74b
loc_65f728:
cmp eax, 4
jne short loc_65f736
mov dword ptr [ecx + 03Ch], 03F800000h
jmp short loc_65f74b
loc_65f736:
cmp eax, 6
jne short loc_65f744
mov dword ptr [ecx + 03Ch], 040000000h
jmp short loc_65f74b
loc_65f744:
mov dword ptr [ecx + 03Ch], 040400000h
loc_65f74b:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], edx
jmp dword ptr [eax + 020h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
