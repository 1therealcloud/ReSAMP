.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7dff00
public loc_7dff2e
public loc_7dff40
public loc_7dff55
public loc_7dff6a
public loc_7dff7f
public loc_7dffa2
.text segment byte public use32 'CODE'
sub_7dff00:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
push edi
je near ptr loc_7dffa2
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je near ptr loc_7dffa2
mov edi, dword ptr [eax + 4]
cmp edi, 02Ah
je short loc_7dff2e
cmp edi, 071h
je short loc_7dff2e
cmp edi, 029Ah
jne short loc_7dffa2
loc_7dff2e:
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_7dff40
push eax
mov eax, dword ptr [esi + 028h]
push eax
call dword ptr [esi + 024h]
add esp, 8
loc_7dff40:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [ecx + 03Ch]
test eax, eax
je short loc_7dff55
mov edx, dword ptr [esi + 028h]
push eax
push edx
call dword ptr [esi + 024h]
add esp, 8
loc_7dff55:
mov eax, dword ptr [esi + 01Ch]
mov eax, dword ptr [eax + 038h]
test eax, eax
je short loc_7dff6a
mov ecx, dword ptr [esi + 028h]
push eax
push ecx
call dword ptr [esi + 024h]
add esp, 8
loc_7dff6a:
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [edx + 030h]
test eax, eax
je short loc_7dff7f
push eax
mov eax, dword ptr [esi + 028h]
push eax
call dword ptr [esi + 024h]
add esp, 8
loc_7dff7f:
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 028h]
push ecx
push edx
call dword ptr [esi + 024h]
add esp, 8
xor eax, eax
cmp edi, 071h
mov dword ptr [esi + 01Ch], 0
setne al
dec eax
pop edi
and al, 0FDh
pop esi
ret
loc_7dffa2:
pop edi
mov eax, 0FFFFFFFEh
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
