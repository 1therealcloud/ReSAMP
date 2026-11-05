.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_669980
public loc_6699a8
public loc_6699bd
.text segment byte public use32 'CODE'
sub_669980:
mov edx, dword ptr [ecx + 030h]
push esi
mov esi, dword ptr [edx]
cmp esi, 1
jne short loc_6699a8
mov eax, dword ptr [esp + 8]
add edx, 4
mov esi, dword ptr [edx]
mov ecx, eax
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 8
loc_6699a8:
mov eax, dword ptr [ecx + 038h]
lea ecx, [eax + 1]
lea eax, [eax + eax*2]
cmp ecx, esi
lea ecx, [edx + eax*4 - 8]
jge short loc_6699bd
lea ecx, [edx + eax*4 + 010h]
loc_6699bd:
mov esi, dword ptr [ecx]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
