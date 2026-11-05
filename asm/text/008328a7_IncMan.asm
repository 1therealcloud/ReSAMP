.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___addl:near
public __IncMan
public loc_8328d8
public loc_8328f1
.text segment byte public use32 'CODE'
__IncMan:
mov eax, dword ptr [esp + 8]
push esi
push edi
push 020h
pop ecx
cdq
idiv ecx
mov edi, dword ptr [esp + 0Ch]
mov esi, eax
lea eax, [edi + esi*4]
push eax
push 01Fh
pop ecx
sub ecx, edx
xor edx, edx
inc edx
shl edx, cl
push edx
push dword ptr [eax]
call near ptr ___addl
add esp, 0Ch
dec esi
js short loc_8328f1
lea edi, [edi + esi*4]
loc_8328d8:
test eax, eax
je short loc_8328f1
push edi
push 1
push dword ptr [edi]
call near ptr ___addl
add esp, 0Ch
dec esi
sub edi, 4
test esi, esi
jge short loc_8328d8
loc_8328f1:
pop edi
pop esi
ret
.text ends
end
