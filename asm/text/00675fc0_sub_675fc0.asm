.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_675fc0
public loc_675fe5
public loc_675fff
.text segment byte public use32 'CODE'
sub_675fc0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
movsx ecx, word ptr [edx + 02Ch]
push edi
mov edi, dword ptr [eax + 02Ch]
add edi, 2
cmp ecx, edi
mov dword ptr [eax + 018h], ecx
jne short loc_675fe5
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 029h], 1
loc_675fe5:
xor ecx, ecx
cmp byte ptr [eax + 02Ah], cl
je short loc_675fff
mov edi, dword ptr [eax + 018h]
cmp edi, dword ptr [eax + 02Ch]
jne short loc_675fff
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 029h], 1
loc_675fff:
mov dword ptr [eax + 014h], ecx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
