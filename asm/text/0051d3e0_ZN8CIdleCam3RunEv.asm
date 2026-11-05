.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CIdleCam12ProcessSlerpEPfS0_:near
extern _ZN8CIdleCam14ProcessFOVZoomEf:near
extern _ZN8CIdleCam18FinaliseIdleCameraEfff:near
extern _ZN8CIdleCam22ProcessTargetSelectionEv:near
extern unk_858c54:byte
public _ZN8CIdleCam3RunEv
public loc_51d3fb
public loc_51d42e
public loc_51d430
.text segment byte public use32 'CODE'
_ZN8CIdleCam3RunEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 010h
test eax, eax
push esi
mov esi, ecx
jge short loc_51d3fb
fadd dword ptr ds:[unk_858c54]
loc_51d3fb:
mov ecx, esi
fstp dword ptr [esp + 8]
call near ptr _ZN8CIdleCam22ProcessTargetSelectionEv
fld dword ptr [esp + 8]
fsub dword ptr [esi + 02Ch]
mov dword ptr [esp + 4], 03F800000h
fcom dword ptr [esi + 08Ch]
fnstsw ax
test ah, 5
jp short loc_51d42e
fdiv dword ptr [esi + 08Ch]
fstp dword ptr [esp + 4]
jmp short loc_51d430
loc_51d42e:
fstp st(0)
loc_51d430:
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 014h]
push edx
mov ecx, esi
call near ptr _ZN8CIdleCam12ProcessSlerpEPfS0_
fst dword ptr [esp + 8]
mov eax, dword ptr [esp + 8]
fstp dword ptr [esi + 024h]
push eax
mov ecx, esi
call near ptr _ZN8CIdleCam14ProcessFOVZoomEf
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN8CIdleCam18FinaliseIdleCameraEfff
pop esi
add esp, 010h
ret
db 090h
.text ends
end
