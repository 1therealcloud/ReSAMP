.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_658af0:near
extern sub_659e90:near
public CTask_86F4EC__m20
public loc_65a8a2
public loc_65a8b8
public loc_65a8ce
public loc_65a8e4
.text segment byte public use32 'CODE'
CTask_86F4EC__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 066h
je near ptr loc_65a8ce
sub eax, 062h
je short loc_65a8b8
sub eax, 02BEh
jne near ptr loc_65a8e4
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx]
test eax, eax
je short loc_65a8a2
test byte ptr [eax + 0470h], 8
jne short loc_65a8a2
mov edi, dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
push edi
push 066h
mov ecx, esi
mov dword ptr [eax + 0750h], edx
call near ptr sub_659e90
push edi
mov ecx, esi
mov ebx, eax
call near ptr sub_658af0
fst dword ptr [edi + 0558h]
mov eax, ebx
fstp dword ptr [edi + 055Ch]
pop ebx
pop edi
pop esi
ret 4
loc_65a8a2:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0516h
mov ecx, esi
call near ptr sub_659e90
pop edi
pop esi
ret 4
loc_65a8b8:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_659e90
pop edi
pop esi
ret 4
loc_65a8ce:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr sub_659e90
pop edi
pop esi
ret 4
loc_65a8e4:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
