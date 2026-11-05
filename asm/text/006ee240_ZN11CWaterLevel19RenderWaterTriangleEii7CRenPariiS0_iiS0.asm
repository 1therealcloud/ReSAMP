.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6ecf00:near
extern sub_6eddc0:near
extern sub_6ee080:near
extern sub_6ee5a0:near
extern unk_c1f950:byte
extern unk_c1f954:byte
extern unk_c1f958:byte
extern unk_c1f95c:byte
public _ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_
public loc_6ee27a
public loc_6ee280
public loc_6ee2ac
public loc_6ee328
public loc_6ee3ae
public loc_6ee42d
public loc_6ee49d
public loc_6ee518
.text segment byte public use32 'CODE'
_ZN11CWaterLevel19RenderWaterTriangleEii7CRenPariiS0_iiS0_:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr ds:[unk_c1f958]
cmp edx, ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
jge near ptr loc_6ee518
cmp esi, dword ptr ds:[unk_c1f95c]
jle near ptr loc_6ee518
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 048h]
cmp eax, ecx
jge short loc_6ee27a
mov dword ptr [esp + 014h], eax
mov edi, ecx
jmp short loc_6ee280
loc_6ee27a:
mov dword ptr [esp + 014h], ecx
mov edi, eax
loc_6ee280:
mov ebx, dword ptr [esp + 014h]
cmp ebx, dword ptr ds:[unk_c1f950]
jge near ptr loc_6ee49d
mov ebx, dword ptr ds:[unk_c1f954]
cmp edi, ebx
jle near ptr loc_6ee49d
cmp esi, ebp
jg short loc_6ee2ac
mov ebp, dword ptr ds:[unk_c1f95c]
cmp edx, ebp
jge short loc_6ee328
loc_6ee2ac:
mov ebx, dword ptr [esp + 04Ch]
sub esp, 010h
mov edi, esp
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 068h]
push ecx
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 070h]
mov dword ptr [edi + 0Ch], ebx
mov edi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
mov esi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 064h]
push eax
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [esp + 06Ch]
push edx
push ebp
mov dword ptr [ecx + 0Ch], esi
call near ptr sub_6ecf00
add esp, 04Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee328:
mov ebp, dword ptr ds:[unk_c1f950]
sub esp, 010h
cmp edi, ebp
jle short loc_6ee3ae
mov ebx, dword ptr [esp + 05Ch]
mov edi, esp
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 068h]
push ecx
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 070h]
mov dword ptr [edi + 0Ch], ebx
mov edi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
mov esi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 064h]
push eax
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [esp + 06Ch]
push edx
push ebp
mov dword ptr [ecx + 0Ch], esi
call near ptr sub_6ee5a0
add esp, 04Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee3ae:
cmp dword ptr [esp + 024h], ebx
mov edi, esp
push ecx
mov ecx, dword ptr [esp + 058h]
push ecx
jge short loc_6ee42d
mov ebp, dword ptr [esp + 064h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [esp + 068h]
mov dword ptr [edi + 4], ebp
mov ebp, dword ptr [esp + 06Ch]
mov dword ptr [edi + 8], ebp
mov ebp, dword ptr [esp + 070h]
mov dword ptr [edi + 0Ch], ebp
mov edi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
mov esi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 064h]
push eax
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [esp + 06Ch]
push edx
push ebx
mov dword ptr [ecx + 0Ch], esi
call near ptr sub_6ee5a0
add esp, 04Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee42d:
mov ebx, dword ptr [esp + 064h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 068h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 06Ch]
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 070h]
mov dword ptr [edi + 0Ch], ebx
mov edi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
mov esi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [esp + 068h]
push eax
push edx
mov dword ptr [ecx + 0Ch], esi
call near ptr sub_6eddc0
add esp, 048h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee49d:
mov ebx, dword ptr [esp + 04Ch]
sub esp, 010h
mov edi, esp
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 060h]
push ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 068h]
push ecx
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 070h]
mov dword ptr [edi + 0Ch], ebx
mov edi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], edi
mov edi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], edi
mov edi, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], edi
mov ecx, dword ptr [esp + 058h]
push ecx
push esi
mov esi, dword ptr [esp + 04Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], esi
mov esi, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], esi
mov esi, dword ptr [esp + 068h]
push eax
push edx
mov dword ptr [ecx + 0Ch], esi
call near ptr sub_6ee080
add esp, 048h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_6ee518:
mov ecx, dword ptr [esp + 04Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 0Ch], ecx
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 054h]
push eax
push ecx
mov ecx, dword ptr [esp + 04Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 0Ch], ecx
mov eax, dword ptr [esp + 058h]
push eax
mov eax, dword ptr [esp + 048h]
push esi
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 058h]
push ecx
push edx
call near ptr sub_6ee080
add esp, 048h
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
