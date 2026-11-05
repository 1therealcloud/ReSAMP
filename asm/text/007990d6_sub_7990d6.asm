.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aVectorDimens_0:byte
extern aVectorDimensio:byte
extern sub_78283c:near
extern sub_7921dc:near
extern sub_798e60:near
public sub_7990d6
public loc_79910d
public loc_79913a
public loc_799153
public loc_799155
.text segment byte public use32 'CODE'
sub_7990d6:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
test esi, esi
push edi
mov edi, ecx
je short loc_799153
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_798e60
test eax, eax
jge short loc_79910d
push offset aVectorDimensio
push 0BF4h
lea eax, [edi + 020h]
push eax
push edi
call near ptr sub_7921dc
add esp, 010h
jmp short loc_799153
loc_79910d:
cmp dword ptr [ebp + 8], 1
jb short loc_79913a
cmp dword ptr [ebp + 8], 4
ja short loc_79913a
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_799153
push 0
push dword ptr [ebp + 8]
mov ecx, eax
push 1
push dword ptr [esi + 014h]
push 1
call near ptr sub_78283c
jmp short loc_799155
loc_79913a:
push 4
push offset aVectorDimens_0
push 0BECh
lea eax, [edi + 020h]
push eax
push edi
call near ptr sub_7921dc
add esp, 014h
loc_799153:
xor eax, eax
loc_799155:
pop edi
pop esi
pop ebp
ret 8
.text ends
end
