.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotSconvert:byte
extern aImplicitly:byte
extern aSCannotSconver:byte
extern gta_empty_string:byte
extern sub_7921dc:near
extern sub_792945:near
extern sub_793eb2:near
public sub_7941e0
public loc_794204
public loc_79420b
public loc_794210
public loc_794268
public loc_794281
.text segment byte public use32 'CODE'
sub_7941e0:
push ebp
mov ebp, esp
sub esp, 0200h
cmp dword ptr [ebp + 018h], 0
push ebx
push edi
mov edi, ecx
jne short loc_794204
push 1
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
call near ptr sub_793eb2
test eax, eax
je short loc_79420b
loc_794204:
mov ebx, offset gta_empty_string
jmp short loc_794210
loc_79420b:
mov ebx, offset aImplicitly
loc_794210:
push esi
push dword ptr [ebp + 010h]
mov esi, 0FFh
push esi
lea eax, [ebp - 0100h]
push eax
mov ecx, edi
call near ptr sub_792945
push dword ptr [ebp + 014h]
lea eax, [ebp - 0200h]
push esi
push eax
mov ecx, edi
call near ptr sub_792945
cmp dword ptr [ebp + 0Ch], 0
pop esi
lea eax, [ebp - 0100h]
push eax
lea eax, [ebp - 0200h]
push eax
push ebx
jne short loc_794268
push offset aCannotSconvert
push 0BC9h
push dword ptr [ebp + 8]
push edi
call near ptr sub_7921dc
add esp, 01Ch
jmp short loc_794281
loc_794268:
push dword ptr [ebp + 0Ch]
push offset aSCannotSconver
push 0BC9h
push dword ptr [ebp + 8]
push edi
call near ptr sub_7921dc
add esp, 020h
loc_794281:
pop edi
pop ebx
leave
ret 014h
.text ends
end
