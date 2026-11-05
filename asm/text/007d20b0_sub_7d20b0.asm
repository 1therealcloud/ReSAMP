.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d20b0
public loc_7d20fb
.text segment byte public use32 'CODE'
sub_7d20b0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d20fb
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d20fb
mov cl, byte ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov byte ptr [eax + 0DCh], cl
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 0E4h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 0ECh], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 0E0h], edx
mov edx, dword ptr [esp + 018h]
or ch, 040h
mov dword ptr [eax + 0E8h], edx
mov dword ptr [eax + 8], ecx
loc_7d20fb:
ret
db 090h,090h,090h,090h
.text ends
end
