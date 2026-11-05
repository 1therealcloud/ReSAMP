.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTaskSimpleJumpInAir:byte
public _ZN16CTaskSimpleInAirC2Ebbb
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleInAirC2Ebbb:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 010h]
mov dl, byte ptr [esp + 0Ch]
and cl, 1
and dl, 1
shl cl, 1
or cl, dl
mov dl, byte ptr [esi + 024h]
xor eax, eax
and dl, 0F8h
shl cl, 1
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
or cl, dl
mov dl, byte ptr [esp + 8]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleJumpInAir
and dl, 1
or cl, dl
mov byte ptr [esi + 024h], cl
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov byte ptr [esi + 034h], al
mov byte ptr [esi + 035h], al
mov dword ptr [esi + 038h], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], 01F4h
mov byte ptr [esi + 034h], 1
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
