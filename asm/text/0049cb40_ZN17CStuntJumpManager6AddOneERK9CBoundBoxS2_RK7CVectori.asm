.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZN5CPoolI10CStuntJumpS0_E3NewEv:near
public _ZN17CStuntJumpManager6AddOneERK9CBoundBoxS2_RK7CVectori
public loc_49cb53
public loc_49cb57
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager6AddOneERK9CBoundBoxS2_RK7CVectori:
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
test ecx, ecx
je short loc_49cb53
call near ptr _ZN5CPoolI10CStuntJumpS0_E3NewEv
test eax, eax
jne short loc_49cb57
loc_49cb53:
or eax, 0FFFFFFFFh
ret
loc_49cb57:
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, eax
mov ecx, 6
rep movsd
mov esi, dword ptr [esp + 010h]
lea edi, [eax + 018h]
mov ecx, 6
rep movsd
mov esi, dword ptr [edx]
lea ecx, [eax + 030h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 03Ch], ecx
mov byte ptr [eax + 040h], 0
mov byte ptr [eax + 041h], 0
inc dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE]
mov edx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
sub eax, dword ptr [edx]
mov ecx, eax
mov eax, 078787879h
imul ecx
mov eax, edx
sar eax, 5
mov ecx, eax
shr ecx, 01Fh
pop edi
add eax, ecx
pop esi
ret
.text ends
end
