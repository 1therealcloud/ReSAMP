.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorAddAnimTime:near
extern _RtAnimInterpolatorCreate:near
extern _RtAnimInterpolatorSubAnimTime:near
extern _RwEngineInstance:byte
extern _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation:near
extern fZero:byte
public _RtAnimAnimationMakeDelta
public loc_7cdb25
public loc_7cdb59
public loc_7cdb64
public loc_7cdb7a
public loc_7cdb7e
public loc_7cdba1
public loc_7cdbaa
public loc_7cdbae
public loc_7cdbcb
.text segment byte public use32 'CODE'
_RtAnimAnimationMakeDelta:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [ebp]
push edi
mov eax, dword ptr [eax + 4]
push eax
push esi
call near ptr _RtAnimInterpolatorCreate
mov edi, eax
add esp, 8
test edi, edi
jne short loc_7cdb25
pop edi
pop esi
pop ebp
ret
loc_7cdb25:
push ebp
push edi
call near ptr _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
fld dword ptr [esp + 020h]
fsub dword ptr [edi + 4]
add esp, 8
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7cdb59
fld dword ptr [esp + 010h]
push ecx
fchs
fstp dword ptr [esp]
push edi
call near ptr _RtAnimInterpolatorSubAnimTime
jmp short loc_7cdb64
loc_7cdb59:
mov ecx, dword ptr [esp + 010h]
push ecx
push edi
call near ptr _RtAnimInterpolatorAddAnimTime
loc_7cdb64:
mov edx, dword ptr [ebp + 010h]
add esp, 8
test esi, esi
push ebx
lea ebx, [edi + 04Ch]
mov dword ptr [esp + 014h], edx
jle short loc_7cdbcb
mov dword ptr [esp + 018h], esi
loc_7cdb7a:
mov esi, dword ptr [esp + 014h]
loc_7cdb7e:
mov eax, dword ptr [ebp]
push ebx
push esi
call dword ptr [eax + 01Ch]
fld dword ptr [esi + 4]
fcomp dword ptr [ebp + 0Ch]
add esp, 8
fnstsw ax
test ah, 044h
jnp short loc_7cdbae
mov ecx, dword ptr [esi]
mov eax, esi
cmp ecx, esi
je short loc_7cdbaa
mov ecx, dword ptr [edi + 028h]
loc_7cdba1:
mov edx, dword ptr [eax + ecx*1]
add eax, ecx
cmp edx, esi
jne short loc_7cdba1
loc_7cdbaa:
mov esi, eax
jmp short loc_7cdb7e
loc_7cdbae:
mov esi, dword ptr [edi + 024h]
mov ecx, dword ptr [edi + 028h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
add ebx, esi
add edx, ecx
dec eax
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
jne short loc_7cdb7a
loc_7cdbcb:
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 4
mov eax, 1
pop ebx
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
