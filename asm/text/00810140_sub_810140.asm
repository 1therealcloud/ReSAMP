.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_810140
public loc_810174
public loc_81017f
public loc_810199
.text segment byte public use32 'CODE'
sub_810140:
mov ecx, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx + 4]
test esi, esi
lea eax, [ecx + edi*1 + 020h]
je short loc_810174
mov edx, dword ptr [esi + 010h]
not edx
test dl, 1
je short loc_810174
mov edx, dword ptr [esi + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 4]
mov esi, dword ptr [ecx + 0Ch]
mov edx, dword ptr [edx + 0Ch]
sub edx, edi
add edx, esi
jmp short loc_81017f
loc_810174:
mov dword ptr [eax + 4], esi
mov edx, dword ptr [ecx + 0Ch]
sub edx, edi
sub edx, 020h
loc_81017f:
mov dword ptr [eax + 0Ch], edx
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [eax + 4]
mov dword ptr [eax + 010h], 0
test edx, edx
mov dword ptr [eax + 8], ecx
je short loc_810199
mov dword ptr [edx + 8], eax
loc_810199:
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [ecx]
pop edi
mov dword ptr [eax], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
