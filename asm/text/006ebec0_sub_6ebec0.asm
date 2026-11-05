.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6e5280:near
extern sub_6e9940:near
extern unk_8d37f4:byte
public sub_6ebec0
public loc_6ec19f
public loc_6ec463
public loc_6ec46b
.text segment byte public use32 'CODE'
sub_6ebec0:
mov al, byte ptr ds:[unk_8d37f4]
sub esp, 020h
test al, al
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 034h]
push edi
mov edi, dword ptr [esp + 034h]
je near ptr loc_6ec463
mov eax, esi
sub eax, edi
cmp eax, 0A8h
jle near ptr loc_6ec19f
lea eax, [edi + esi*1]
cdq
sub eax, edx
mov edx, dword ptr [esp + 074h]
push 03F000000h
mov ebx, eax
mov eax, dword ptr [esp + 07Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 07Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 034h]
push ecx
sar ebx, 1
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 080h]
add esp, 028h
push 03F000000h
mov ebp, eax
mov eax, dword ptr [esp + 058h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 05Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_6e5280
mov edx, dword ptr [ebp]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [ebp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 074h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 080h]
push ecx
push edx
push ebx
push edi
call near ptr sub_6ebec0
mov ebp, dword ptr [esp + 0C4h]
mov ecx, dword ptr [esp + 0C8h]
mov edx, dword ptr [esp + 0CCh]
add esp, 050h
push 03F000000h
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ebp
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 0Ch], ecx
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 044h]
push edx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 07Ch]
mov edx, dword ptr [esp + 080h]
mov edi, eax
add esp, 028h
push 03F000000h
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 05Ch]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
lea eax, [esp + 034h]
push eax
call near ptr sub_6e5280
mov edx, dword ptr [esp + 0A0h]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [edi]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [edi + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 074h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [esp + 080h]
push ecx
push edx
push esi
push ebx
call near ptr sub_6ebec0
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ec19f:
mov ebx, dword ptr [esp + 040h]
mov ebp, dword ptr [esp + 03Ch]
mov eax, ebx
sub eax, ebp
cmp eax, 0A8h
jle near ptr loc_6ec46b
lea eax, [ebx + ebp*1]
cdq
sub eax, edx
mov edx, dword ptr [esp + 074h]
push 03F000000h
mov ebx, eax
mov eax, dword ptr [esp + 07Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 044h]
push ecx
sar ebx, 1
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 090h]
add esp, 028h
push 03F000000h
mov ebp, eax
mov eax, dword ptr [esp + 068h]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 080h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 05Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 8], eax
mov dword ptr [edx + 0Ch], ecx
lea edx, [esp + 034h]
push edx
call near ptr sub_6e5280
mov edx, dword ptr [ebp]
add esp, 018h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [ebp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [ebp + 0Ch]
mov ebp, dword ptr [esp + 064h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [eax]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx + 0Ch], eax
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 078h]
sub esp, 010h
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [esp + 07Ch]
push ebx
push eax
push esi
push edi
call near ptr sub_6ebec0
mov edx, dword ptr [esp + 0C4h]
mov eax, dword ptr [esp + 0C8h]
add esp, 050h
push 03F000000h
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 070h]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ecx + 8], eax
lea eax, [esp + 044h]
push eax
mov dword ptr [ecx + 0Ch], edx
call near ptr sub_6e5280
mov edx, dword ptr [esp + 08Ch]
add esp, 028h
push 03F000000h
sub esp, 010h
mov ebp, eax
mov eax, dword ptr [esp + 07Ch]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 058h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 05Ch]
sub esp, 010h
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_6e5280
mov ecx, dword ptr [esp + 09Ch]
add esp, 018h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 090h]
mov dword ptr [edx + 0Ch], ecx
sub esp, 010h
mov ecx, dword ptr [esp + 074h]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 078h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [ebp]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [ebp + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [eax]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 080h]
push ecx
push ebx
push esi
push edi
mov dword ptr [edx + 0Ch], eax
call near ptr sub_6ebec0
add esp, 050h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_6ec463:
mov ebx, dword ptr [esp + 040h]
mov ebp, dword ptr [esp + 03Ch]
loc_6ec46b:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
push 0
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
push ebx
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
push ebp
mov dword ptr [edx + 8], eax
push esi
push edi
mov dword ptr [edx + 0Ch], ecx
call near ptr sub_6e9940
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [esp + 0CCh]
add esp, 054h
push 1
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 07Ch]
sub esp, 010h
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 094h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 078h]
sub esp, 010h
mov dword ptr [edx + 0Ch], ecx
mov edx, esp
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 090h]
push ebx
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 098h]
push ebp
mov dword ptr [edx + 8], eax
push esi
push edi
mov dword ptr [edx + 0Ch], ecx
call near ptr sub_6e9940
add esp, 054h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
