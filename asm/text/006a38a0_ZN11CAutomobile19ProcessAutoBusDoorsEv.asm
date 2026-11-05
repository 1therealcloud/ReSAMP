.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fOne:byte
extern unk_858c54:byte
extern unk_858f44:byte
public _ZN11CAutomobile19ProcessAutoBusDoorsEv
public loc_6a3918
public loc_6a392a
public loc_6a393e
public loc_6a3952
public loc_6a39a7
public loc_6a39b9
public loc_6a39cd
public loc_6a39e4
public loc_6a3a18
public loc_6a3a42
public loc_6a3a56
.text segment byte public use32 'CODE'
_ZN11CAutomobile19ProcessAutoBusDoorsEv:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0870h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, ecx
jbe near ptr loc_6a39e4
test eax, eax
jbe near ptr loc_6a3a56
add eax, 0FFFFFE0Ch
cmp ecx, eax
jbe near ptr loc_6a3a56
mov eax, dword ptr [esi]
push 2
mov ecx, esi
call dword ptr [eax + 098h]
test al, al
jne short loc_6a3952
test byte ptr [esi + 0486h], 1
jne short loc_6a3952
mov edx, dword ptr [esi]
push 2
mov ecx, esi
call dword ptr [edx + 090h]
test al, al
jne short loc_6a392a
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [esi + 0870h]
add eax, 01F4h
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_6a3918
fadd dword ptr ds:[unk_858c54]
loc_6a3918:
fmul dword ptr ds:[unk_858f44]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 4]
jmp short loc_6a393e
loc_6a392a:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0870h], ecx
mov dword ptr [esp + 4], 0
loc_6a393e:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esi]
push 1
push eax
push 2
push 0Ah
push 0
mov ecx, esi
call dword ptr [edx + 06Ch]
loc_6a3952:
mov edx, dword ptr [esi]
push 3
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne near ptr loc_6a3a56
test byte ptr [esi + 0486h], 4
jne near ptr loc_6a3a56
mov eax, dword ptr [esi]
push 3
mov ecx, esi
call dword ptr [eax + 090h]
test al, al
jne short loc_6a39b9
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [esi + 0870h]
add ecx, 01F4h
test ecx, ecx
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
jge short loc_6a39a7
fadd dword ptr ds:[unk_858c54]
loc_6a39a7:
fmul dword ptr ds:[unk_858f44]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 4]
jmp short loc_6a39cd
loc_6a39b9:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0870h], edx
mov dword ptr [esp + 4], 0
loc_6a39cd:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esi]
push 1
push ecx
push 3
push 8
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
pop esi
pop ecx
ret
loc_6a39e4:
mov eax, dword ptr [esi + 0874h]
test eax, eax
je short loc_6a3a56
mov edx, dword ptr [esi]
push 2
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a3a18
test byte ptr [esi + 0486h], 1
jne short loc_6a3a18
mov eax, dword ptr [esi]
push 1
push 0
push 2
push 0Ah
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a3a18:
mov edx, dword ptr [esi]
push 3
mov ecx, esi
call dword ptr [edx + 098h]
test al, al
jne short loc_6a3a42
test byte ptr [esi + 0486h], 4
jne short loc_6a3a42
mov eax, dword ptr [esi]
push 1
push 0
push 3
push 8
push 0
mov ecx, esi
call dword ptr [eax + 06Ch]
loc_6a3a42:
mov dword ptr [esi + 0874h], 0
mov dword ptr [esi + 0870h], 0
loc_6a3a56:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
