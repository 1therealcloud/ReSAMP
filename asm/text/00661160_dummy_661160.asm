.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_661160
public loc_661182
public loc_66119d
.text segment byte public use32 'CODE'
dummy_661160:
mov edx, dword ptr [esp + 4]
movsx ecx, word ptr [edx + 02Ch]
cmp ecx, 0131h
mov eax, dword ptr [esp + 8]
mov dword ptr [eax + 018h], ecx
jne short loc_661182
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 028h], 1
loc_661182:
xor ecx, ecx
cmp byte ptr [eax + 029h], cl
je short loc_66119d
cmp dword ptr [eax + 018h], 012Fh
jne short loc_66119d
mov dword ptr [edx + 01Ch], 0C47A0000h
mov byte ptr [eax + 028h], 1
loc_66119d:
mov dword ptr [eax + 014h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
