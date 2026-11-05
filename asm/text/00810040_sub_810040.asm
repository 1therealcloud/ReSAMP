.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_810040
public loc_810063
public loc_810066
public loc_81007e
public loc_81008e
public loc_8100ac
public loc_8100ba
.text segment byte public use32 'CODE'
sub_810040:
mov eax, dword ptr [esp + 4]
push esi
add eax, -020h
push edi
mov edi, dword ptr [eax]
mov ecx, dword ptr [eax + 8]
mov esi, dword ptr [eax + 4]
mov dword ptr [eax + 010h], 0
mov edx, dword ptr [edi + 4]
test edx, edx
je short loc_810063
cmp eax, edx
jae short loc_810066
loc_810063:
mov dword ptr [edi + 4], eax
loc_810066:
test ecx, ecx
je short loc_81008e
mov edx, dword ptr [ecx + 010h]
not edx
test dl, 1
je short loc_81008e
test esi, esi
mov dword ptr [ecx + 4], esi
je short loc_81007e
mov dword ptr [esi + 8], ecx
loc_81007e:
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [ecx + 0Ch]
add eax, 020h
add edx, eax
mov eax, ecx
mov dword ptr [ecx + 0Ch], edx
loc_81008e:
test esi, esi
je short loc_8100ba
mov ecx, dword ptr [esi + 010h]
not ecx
test cl, 1
je short loc_8100ba
mov edx, dword ptr [esi + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_8100ac
mov dword ptr [ecx + 8], eax
loc_8100ac:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 0Ch]
add ecx, 020h
add edx, ecx
mov dword ptr [eax + 0Ch], edx
loc_8100ba:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
