.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6698e0
public loc_669906
public loc_669936
public loc_669954
.text segment byte public use32 'CODE'
sub_6698e0:
mov edx, dword ptr [ecx + 030h]
cmp dword ptr [edx], 1
push esi
jne short loc_669906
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
loc_669906:
mov eax, dword ptr [ecx + 038h]
test eax, eax
jne short loc_669954
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_669936
mov esi, dword ptr [eax + 030h]
lea ecx, [eax + 030h]
mov eax, dword ptr [esp + 8]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_669936:
mov esi, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 8]
add ecx, 4
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
loc_669954:
lea eax, [eax + eax*2]
lea ecx, [edx + eax*4 - 8]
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
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
