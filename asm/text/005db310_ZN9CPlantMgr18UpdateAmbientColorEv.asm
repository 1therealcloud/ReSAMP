.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle13GetAmbientRedEv:near
extern _ZN10CTimeCycle14GetAmbientBlueEv:near
extern _ZN10CTimeCycle15GetAmbientGreenEv:near
extern _ZN9CPlantMgr14m_AmbientColorE:byte
extern __ftol2:near
extern unk_858fa0:byte
extern unk_86327c:byte
extern unk_c03a45:byte
extern unk_c03a46:byte
public _ZN9CPlantMgr18UpdateAmbientColorEv
public loc_5db39d
public loc_5db3a8
public loc_5db3af
.text segment byte public use32 'CODE'
_ZN9CPlantMgr18UpdateAmbientColorEv:
sub esp, 010h
push ebx
call near ptr _ZN10CTimeCycle13GetAmbientRedEv
fstp dword ptr [esp + 8]
call near ptr _ZN10CTimeCycle15GetAmbientGreenEv
fstp dword ptr [esp + 0Ch]
call near ptr _ZN10CTimeCycle14GetAmbientBlueEv
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858fa0]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858fa0]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr ds:[unk_858fa0]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86327c]
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_86327c]
mov ebx, 040h
sub ebx, eax
call near ptr __ftol2
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86327c]
mov ecx, 040h
sub ecx, eax
mov dword ptr [esp + 4], ecx
call near ptr __ftol2
mov ecx, 040h
sub ecx, eax
mov eax, 0FFh
cmp bx, ax
jbe short loc_5db39d
mov ebx, eax
loc_5db39d:
cmp word ptr [esp + 4], ax
jbe short loc_5db3a8
mov dword ptr [esp + 4], eax
loc_5db3a8:
cmp cx, ax
jbe short loc_5db3af
mov ecx, eax
loc_5db3af:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN9CPlantMgr14m_AmbientColorE], bl
mov byte ptr ds:[unk_c03a45], al
mov byte ptr ds:[unk_c03a46], cl
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
