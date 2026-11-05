.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_7820b8:near
public sub_78363f
public loc_783651
public loc_783655
public loc_78366f
.text segment byte public use32 'CODE'
sub_78363f:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr sub_781efd
test eax, eax
jne short loc_783655
loc_783651:
xor eax, eax
jmp short loc_78366f
loc_783655:
lea eax, [edi + 010h]
lea ecx, [esi + 010h]
call near ptr sub_7820b8
test eax, eax
je short loc_783651
mov eax, dword ptr [edi + 030h]
sub eax, dword ptr [esi + 030h]
neg eax
sbb eax, eax
inc eax
loc_78366f:
pop edi
pop esi
ret 4
.text ends
end
