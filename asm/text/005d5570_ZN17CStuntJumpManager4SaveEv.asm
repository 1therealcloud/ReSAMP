.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
public _ZN17CStuntJumpManager4SaveEv
public loc_5d5590
public loc_5d55af
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager4SaveEv:
push esi
push edi
push 4
push offset _ZN17CStuntJumpManager11m_iNumJumpsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
add esp, 8
xor edi, edi
xor esi, esi
jmp short loc_5d5590
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d5590:
mov eax, dword ptr [ecx + 4]
mov al, byte ptr [edi + eax*1]
test al, al
js short loc_5d55af
mov eax, dword ptr [ecx]
add eax, esi
push 044h
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
add esp, 8
loc_5d55af:
add esi, 044h
inc edi
cmp esi, 04400h
jl short loc_5d5590
pop edi
mov al, 1
pop esi
ret
.text ends
end
