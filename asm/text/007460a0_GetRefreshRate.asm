.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Direct3DCreate9:near
extern uiAdapter:byte
public GetRefreshRate
public loc_7460c5
public loc_7460d4
public loc_7460f0
public loc_746131
public loc_74613a
public loc_746153
public loc_746163
.text segment byte public use32 'CODE'
GetRefreshRate:
sub esp, 010h
push ebx
push ebp
push esi
push edi
push 01Fh
call near ptr Direct3DCreate9
mov esi, eax
mov eax, dword ptr [esp + 02Ch]
cmp eax, 020h
mov ebp, 07FFFFFFFh
jne short loc_7460c5
mov ebx, 016h
jmp short loc_7460d4
loc_7460c5:
xor ebx, ebx
cmp eax, 018h
setne bl
dec ebx
and ebx, 0FFFFFFFDh
add ebx, 017h
loc_7460d4:
mov ecx, dword ptr ds:[uiAdapter]
mov eax, dword ptr [esi]
push ebx
push ecx
push esi
call dword ptr [eax + 018h]
xor edi, edi
test eax, eax
mov dword ptr [esp + 02Ch], eax
jle short loc_74613a
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7460f0:
mov ecx, dword ptr ds:[uiAdapter]
mov edx, dword ptr [esi]
lea eax, [esp + 010h]
push eax
push edi
push ebx
push ecx
push esi
call dword ptr [edx + 01Ch]
mov edx, dword ptr [esp + 024h]
cmp dword ptr [esp + 010h], edx
jne short loc_746131
mov eax, dword ptr [esp + 028h]
cmp dword ptr [esp + 014h], eax
jne short loc_746131
cmp dword ptr [esp + 01Ch], ebx
jne short loc_746131
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_746153
cmp eax, ebp
jae short loc_746131
cmp eax, 03Ch
jb short loc_746131
mov ebp, eax
loc_746131:
mov eax, dword ptr [esp + 02Ch]
inc edi
cmp edi, eax
jl short loc_7460f0
loc_74613a:
mov edx, dword ptr [esi]
push esi
call dword ptr [edx + 8]
cmp ebp, 07FFFFFFFh
jne short loc_746163
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
add esp, 010h
ret
loc_746153:
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx + 8]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_746163:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
