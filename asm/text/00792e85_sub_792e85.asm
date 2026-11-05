.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aObjectLiterals:byte
extern sub_7921dc:near
public sub_792e85
public loc_792e8a
public loc_792e9f
public loc_792ea7
public loc_792eaa
.text segment byte public use32 'CODE'
sub_792e85:
mov eax, dword ptr [ecx + 0Ch]
jmp short loc_792e9f
loc_792e8a:
mov edx, dword ptr [eax + 010h]
cmp edx, 2
je short loc_792eaa
cmp edx, 3
je short loc_792eaa
cmp edx, 4
je short loc_792eaa
mov eax, dword ptr [eax + 01Ch]
loc_792e9f:
test eax, eax
jne short loc_792e8a
mov eax, dword ptr [esp + 4]
loc_792ea7:
ret 4
loc_792eaa:
push offset aObjectLiterals
push 0BF8h
lea eax, [ecx + 020h]
push eax
push ecx
call near ptr sub_7921dc
add esp, 010h
xor eax, eax
jmp short loc_792ea7
.text ends
end
