.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_654c80:near
public CTask_86F334__m20
public loc_656ea0
public loc_656ec4
public loc_656ee6
public loc_656ef1
public loc_656f06
public loc_656f24
public loc_656f35
public loc_656f47
public loc_656f5c
.text segment byte public use32 'CODE'
CTask_86F334__m20:
push esi
mov esi, ecx
mov al, byte ptr [esi + 049h]
push edi
xor edi, edi
test al, 010h
je short loc_656ea0
push edi
push 0516h
call near ptr sub_654c80
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 0478h]
and edx, 0FFFFFFBFh
pop edi
mov dword ptr [ecx + 0478h], edx
pop esi
ret 4
loc_656ea0:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 01A6h
jg short loc_656f24
je short loc_656f06
sub eax, 0CBh
je short loc_656ee6
sub eax, 0D0h
je short loc_656ec4
sub eax, 0Ah
jne short loc_656f35
loc_656ec4:
test byte ptr [esi + 049h], 2
je near ptr loc_656f5c
mov edx, dword ptr [esp + 0Ch]
push edx
push 0386h
mov ecx, esi
call near ptr sub_654c80
mov edi, eax
pop edi
pop esi
ret 4
loc_656ee6:
mov eax, dword ptr [esp + 0Ch]
and dword ptr [eax + 0478h], 0FFFFFFBFh
loc_656ef1:
push 0
push 0516h
mov ecx, esi
call near ptr sub_654c80
mov edi, eax
pop edi
pop esi
ret 4
loc_656f06:
test byte ptr [esi + 049h], 2
je short loc_656f5c
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0386h
mov ecx, esi
call near ptr sub_654c80
mov edi, eax
pop edi
pop esi
ret 4
loc_656f24:
sub eax, 0384h
je short loc_656ec4
sub eax, 2
je short loc_656f47
sub eax, 3
je short loc_656ef1
loc_656f35:
mov eax, dword ptr [esp + 0Ch]
and dword ptr [eax + 0478h], 0FFFFFFBFh
mov eax, edi
pop edi
pop esi
ret 4
loc_656f47:
push 0
push 0389h
mov ecx, esi
call near ptr sub_654c80
mov edi, eax
pop edi
pop esi
ret 4
loc_656f5c:
push 0
push 01A6h
mov ecx, esi
call near ptr sub_654c80
mov edi, eax
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
