.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _eh_handler_6f4540:near
extern _rand:near
extern unk_858c7c:byte
extern unk_858f34:byte
extern unk_8d3968:byte
public _ZN5CDoor13ProcessImpactEP8CVehicleR7CVectorS3_S3_
public loc_6f4616
public loc_6f462b
public loc_6f463c
public loc_6f4644
public loc_6f4656
public loc_6f465c
public loc_6f466e
public loc_6f467e
public loc_6f46a0
public def_6F460F
public loc_6f46cf
public loc_6f46e9
public loc_6f46ec
public loc_6f4727
public loc_6f472d
public loc_6f474c
public loc_6f4753
public jpt_6F460F
.text segment byte public use32 'CODE'
_ZN5CDoor13ProcessImpactEP8CVehicleR7CVectorS3_S3_:
push -1
push offset _eh_handler_6f4540
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push ebx
push esi
mov esi, dword ptr [esp + 0B0h]
push edi
mov edi, dword ptr [esp + 0C0h]
mov ebx, ecx
sub esp, 0Ch
mov eax, edi
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 044h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [esp + 0BCh]
push edi
push edx
lea eax, [esp + 014h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
mov ecx, dword ptr [esp + 0C4h]
fadd dword ptr [ecx + 8]
add esp, 0Ch
fld dword ptr [eax + 4]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx]
lea ecx, [esp + 05Ch]
fadd dword ptr [eax]
mov eax, dword ptr [esi + 014h]
push eax
fstp dword ptr [esp + 010h]
fsubr dword ptr [esp + 044h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 028h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
call near ptr _ZN7CMatrixC2ERKS_
mov al, byte ptr [ebx + 8]
and al, 0Fh
movzx eax, al
cmp eax, 5
mov dword ptr [esp + 0ACh], 0
db 0Fh,087h,095h,00h,00h,00h ; ja 0x6f46a4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6f4770]
dd offset jpt_6F460F
loc_6f4616:
mov esi, dword ptr [esi + 014h]
mov ecx, dword ptr [esi]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [esi + 8]
jmp short loc_6f46a0
loc_6f462b:
mov esi, dword ptr [esi + 014h]
fld dword ptr [esi + 8]
fchs
fld dword ptr [esi + 4]
fchs
fld dword ptr [esi]
jmp short loc_6f467e
loc_6f463c:
mov esi, dword ptr [esi + 014h]
add esi, 010h
jmp short loc_6f465c
loc_6f4644:
mov esi, dword ptr [esi + 014h]
fld dword ptr [esi + 018h]
fchs
fld dword ptr [esi + 014h]
fchs
fld dword ptr [esi + 010h]
jmp short loc_6f467e
loc_6f4656:
mov esi, dword ptr [esi + 014h]
add esi, 020h
loc_6f465c:
mov ecx, dword ptr [esi]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [esi + 8]
jmp short loc_6f46a0
loc_6f466e:
mov esi, dword ptr [esi + 014h]
fld dword ptr [esi + 028h]
fchs
fld dword ptr [esi + 024h]
fchs
fld dword ptr [esi + 020h]
loc_6f467e:
fchs
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 018h], ecx
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
loc_6f46a0:
mov dword ptr [esp + 020h], eax
def_6F460F:
movzx eax, byte ptr [ebx + 0Ah]
sub eax, 0
je short loc_6f46cf
sub eax, 2
jne short loc_6f46ec
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
jmp short loc_6f46e9
loc_6f46cf:
lea edx, [esp + 018h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 058h]
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 030h], edx
loc_6f46e9:
add esp, 0Ch
loc_6f46ec:
call near ptr _rand
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858f34]
fadd dword ptr ds:[unk_858f34]
fmul dword ptr ds:[unk_8d3968]
fld dword ptr [ebx]
fcomp dword ptr [ebx + 4]
fnstsw ax
test ah, 5
jnp short loc_6f4727
fld dword ptr [esp + 024h]
fcomp st(1)
fstp st(0)
jmp short loc_6f472d
loc_6f4727:
fchs
fcomp dword ptr [esp + 024h]
loc_6f472d:
fnstsw ax
lea ecx, [esp + 05Ch]
mov dword ptr [esp + 0ACh], 0FFFFFFFFh
test ah, 041h
jne short loc_6f474c
call near ptr _ZN7CMatrixD2Ev
mov al, 1
jmp short loc_6f4753
loc_6f474c:
call near ptr _ZN7CMatrixD2Ev
xor al, al
loc_6f4753:
mov ecx, dword ptr [esp + 0A4h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0A4h
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_6F460F:
dd offset loc_6f4616
dd offset loc_6f463c
dd offset loc_6f4656
dd offset loc_6f462b
dd offset loc_6f4644
dd offset loc_6f466e
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
