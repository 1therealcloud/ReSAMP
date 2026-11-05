.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aMatrixDimens_0:byte
extern aMatrixDimensio:byte
extern sub_78283c:near
extern sub_7921dc:near
extern sub_798e60:near
public sub_79915b
public loc_7991c9
public loc_7991e4
public loc_7991fb
public loc_7991fd
.text segment byte public use32 'CODE'
sub_79915b:
push ebp
mov ebp, esp
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov esi, ecx
je near ptr loc_7991fb
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_798e60
test eax, eax
jl short loc_7991e4
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 010h]
mov ecx, esi
call near ptr sub_798e60
test eax, eax
jl short loc_7991e4
cmp dword ptr [ebp + 0Ch], 1
jb short loc_7991c9
cmp dword ptr [ebp + 0Ch], 4
ja short loc_7991c9
cmp dword ptr [ebp + 8], 1
jb short loc_7991c9
cmp dword ptr [ebp + 8], 4
ja short loc_7991c9
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7991fb
push 0
push dword ptr [ebp + 8]
mov ecx, eax
push dword ptr [ebp + 0Ch]
push dword ptr [edi + 014h]
push 2
call near ptr sub_78283c
jmp short loc_7991fd
loc_7991c9:
push 4
push offset aMatrixDimensio
push 0BEDh
lea eax, [esi + 020h]
push eax
push esi
call near ptr sub_7921dc
add esp, 014h
jmp short loc_7991fb
loc_7991e4:
push offset aMatrixDimens_0
push 0BF5h
lea eax, [esi + 020h]
push eax
push esi
call near ptr sub_7921dc
add esp, 010h
loc_7991fb:
xor eax, eax
loc_7991fd:
pop edi
pop esi
pop ebp
ret 0Ch
.text ends
end
