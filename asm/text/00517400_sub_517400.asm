.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern unk_8ccba4:byte
extern unk_8ccbcc:byte
extern unk_8ccbf0:byte
extern unk_b6ec5c:byte
public sub_517400
public loc_51741e
public loc_517470
public loc_517472
public loc_517474
public loc_5174bc
public loc_5174df
public loc_5174ea
.text segment byte public use32 'CODE'
sub_517400:
sub esp, 02Ch
push edi
mov edi, dword ptr [esp + 034h]
mov al, byte ptr [edi + unk_b6ec5c]
sub edi, 014h
test al, al
je short loc_51741e
mov al, 1
pop edi
add esp, 02Ch
ret 014h
loc_51741e:
mov edx, dword ptr [esp + 03Ch]
fld dword ptr [edx]
push ebx
push esi
mov esi, dword ptr [esp + 040h]
fsub dword ptr [esi]
fld dword ptr [edx + 4]
fsub dword ptr [esi + 4]
fld dword ptr [edx + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [edi*4 + unk_8ccbcc]
fnstsw ax
test ah, 1
jne short loc_517470
fcomp dword ptr [edi*4 + unk_8ccbf0]
fnstsw ax
test ah, 041h
jp short loc_517472
mov bl, 1
jmp short loc_517474
loc_517470:
fstp st(0)
loc_517472:
xor bl, bl
loc_517474:
cmp byte ptr [esp + 04Ch], 0
mov al, 1
je short loc_5174bc
mov eax, dword ptr [ecx + 021Ch]
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 1
lea ecx, [esp + 06Ch]
push ecx
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], eax
lea eax, [esp + 030h]
push eax
push esi
push edx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
neg al
sbb al, al
inc al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
loc_5174bc:
lea ecx, [edi + 014h]
cmp ecx, 014h
jl short loc_5174ea
cmp ecx, 01Ch
jg short loc_5174ea
test bl, bl
je short loc_5174df
test al, al
je short loc_5174df
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr ds:[unk_8ccba4]
jbe short loc_5174ea
loc_5174df:
pop esi
pop ebx
mov al, 1
pop edi
add esp, 02Ch
ret 014h
loc_5174ea:
pop esi
pop ebx
xor al, al
pop edi
add esp, 02Ch
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
