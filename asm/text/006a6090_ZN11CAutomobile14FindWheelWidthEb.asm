.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_858c98:byte
extern unk_858f14:byte
extern unk_858f50:byte
extern unk_8595f0:byte
extern unk_8710cc:byte
extern unk_87111c:byte
public _ZN11CAutomobile14FindWheelWidthEb
public loc_6a60ac
public loc_6a60af
public loc_6a60d1
public loc_6a60de
public loc_6a60eb
public loc_6a60f1
public loc_6a6103
public loc_6a6110
public loc_6a611d
public loc_6a6122
public loc_6a6128
public loc_6a6136
.text segment byte public use32 'CODE'
_ZN11CAutomobile14FindWheelWidthEb:
mov dl, byte ptr [esp + 4]
test dl, dl
push esi
mov si, word ptr [ecx + 022h]
movsx eax, si
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
jne short loc_6a60ac
fld dword ptr [eax + 040h]
jmp short loc_6a60af
loc_6a60ac:
fld dword ptr [eax + 044h]
loc_6a60af:
test dl, dl
fmul dword ptr ds:[unk_87111c]
mov ecx, dword ptr [ecx + 038Ch]
je short loc_6a60f1
test ch, 0F0h
je short loc_6a6128
test ch, 010h
je short loc_6a60d1
fmul dword ptr ds:[unk_858f50]
jmp short loc_6a6128
loc_6a60d1:
test ch, 020h
je short loc_6a60de
fmul dword ptr ds:[unk_858c98]
jmp short loc_6a6128
loc_6a60de:
test ch, 040h
je short loc_6a60eb
fmul dword ptr ds:[unk_858f14]
jmp short loc_6a6128
loc_6a60eb:
test ch, ch
jns short loc_6a6128
jmp short loc_6a6122
loc_6a60f1:
test ch, 0Fh
je short loc_6a6128
test ch, 1
je short loc_6a6103
fmul dword ptr ds:[unk_858f50]
jmp short loc_6a6128
loc_6a6103:
test ch, 2
je short loc_6a6110
fmul dword ptr ds:[unk_858c98]
jmp short loc_6a6128
loc_6a6110:
test ch, 4
je short loc_6a611d
fmul dword ptr ds:[unk_858f14]
jmp short loc_6a6128
loc_6a611d:
test ch, 8
je short loc_6a6128
loc_6a6122:
fmul dword ptr ds:[unk_8595f0]
loc_6a6128:
cmp si, 023Bh
pop esi
jne short loc_6a6136
fmul dword ptr ds:[unk_8710cc]
loc_6a6136:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
