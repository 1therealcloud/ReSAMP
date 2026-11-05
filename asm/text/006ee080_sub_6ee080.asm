.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6e8ed0:near
extern sub_6ecf00:near
extern unk_8d37f4:byte
public sub_6ee080
public loc_6ee134
.text segment byte public use32 'CODE'
sub_6ee080:
mov al, byte ptr ds:[unk_8d37f4]
test al, al
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov edi, dword ptr [esp + 014h]
je near ptr loc_6ee134
mov eax, esi
sub eax, edi
cmp eax, 0A8h
jle near ptr loc_6ee134
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 050h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 058h]
push ecx
mov ecx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [esp + 050h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 04Ch]
push esi
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 064h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 058h]
lea eax, [edi + esi*1]
cdq
push ecx
sub eax, edx
sar eax, 1
push edi
push eax
call near ptr sub_6ecf00
add esp, 04Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee134:
mov ebx, dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
push 0
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ebx
mov dword ptr [edx + 4], ebp
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [esp + 04Ch]
push eax
mov eax, dword ptr [esp + 054h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 050h]
push esi
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 05Ch]
push edx
push edi
call near ptr sub_6e8ed0
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 0A4h]
add esp, 04Ch
push 1
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esp + 05Ch]
push eax
mov eax, dword ptr [esp + 04Ch]
push ecx
mov ecx, dword ptr [esp + 054h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [esp + 050h]
push esi
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esp + 05Ch]
push eax
push edi
call near ptr sub_6e8ed0
add esp, 04Ch
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
