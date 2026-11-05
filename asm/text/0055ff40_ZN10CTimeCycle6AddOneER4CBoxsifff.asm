.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle10m_NumBoxesE:byte
extern _ZN10CTimeCycle8m_aBoxesE:byte
extern __ftol2:near
extern unk_858b90:byte
extern unk_858c58:byte
extern unk_85950c:byte
extern unk_b7c568:byte
extern unk_b7c56a:byte
extern unk_b7c56c:byte
extern unk_b7c570:byte
extern unk_b7c574:byte
public _ZN10CTimeCycle6AddOneER4CBoxsifff
public loc_55ffab
.text segment byte public use32 'CODE'
_ZN10CTimeCycle6AddOneER4CBoxsifff:
fld dword ptr [esp + 010h]
mov ax, word ptr [esp + 8]
fmul dword ptr ds:[unk_858c58]
mov edx, dword ptr [esp + 014h]
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN10CTimeCycle10m_NumBoxesE]
push esi
mov esi, dword ptr [esp + 010h]
lea ebx, [ebp + ebp*4]
shl ebx, 3
push edi
lea edi, [ebx + _ZN10CTimeCycle8m_aBoxesE]
mov ecx, 6
rep movsd
mov ecx, dword ptr [esp + 01Ch]
mov word ptr [ebx + unk_b7c568], ax
mov dword ptr [ebx + unk_b7c56c], ecx
fstp dword ptr [ebx + unk_b7c570]
mov dword ptr [ebx + unk_b7c574], edx
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
jne short loc_55ffab
mov dword ptr [esp + 028h], 040800000h
loc_55ffab:
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_85950c]
call near ptr __ftol2
pop edi
inc ebp
pop esi
mov dword ptr ds:[_ZN10CTimeCycle10m_NumBoxesE], ebp
pop ebp
mov byte ptr [ebx + unk_b7c56a], al
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
