.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CFont14character_codeEh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern aFec_ast:byte
extern aFec_bsp:byte
extern aFec_clk:byte
extern aFec_dll:byte
extern aFec_dot:byte
extern aFec_dwa:byte
extern aFec_end:byte
extern aFec_etr:byte
extern aFec_fnc:byte
extern aFec_fws:byte
extern aFec_hme:byte
extern aFec_irt:byte
extern aFec_lal:byte
extern aFec_lct:byte
extern aFec_lfa:byte
extern aFec_lsf:byte
extern aFec_lwd:byte
extern aFec_min:byte
extern aFec_nlk:byte
extern aFec_nmn:byte
extern aFec_pgd:byte
extern aFec_pgu:byte
extern aFec_pls:byte
extern aFec_psb:byte
extern aFec_ral:byte
extern aFec_rct:byte
extern aFec_rfa:byte
extern aFec_rsf:byte
extern aFec_rtn:byte
extern aFec_rwd:byte
extern aFec_sft:byte
extern aFec_slk:byte
extern aFec_spc:byte
extern aFec_tab:byte
extern aFec_upa:byte
extern aFec_wrc:byte
extern aFecstar:byte
extern unk_b7149c:byte
extern unk_b714bc:byte
extern unk_b714bd:byte
extern unk_ba67c8:byte
public _ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType
public loc_52fe74
public loc_52fe8d
public loc_52feb3
public loc_52fed9
public loc_52fefe
public loc_52ff10
public loc_52ff26
public loc_52ff45
public loc_52ff5a
public loc_52ff6f
public loc_52ff84
public loc_52ff99
public loc_52ffae
public loc_52ffc3
public loc_52ffd8
public loc_52ffed
public loc_530002
public loc_530017
public loc_53002c
public loc_530041
public loc_530056
public loc_53006b
public loc_530080
public loc_530096
public loc_5300ac
public loc_5300c2
public loc_5300d8
public loc_5300eb
public loc_530100
public loc_530113
public loc_530126
public loc_530139
public loc_53014c
public loc_53015d
public loc_530162
public loc_530180
public loc_530195
public loc_5301aa
public loc_5301bf
public loc_5301d4
public loc_5301e9
public loc_5301fe
public loc_530213
public loc_530228
public loc_53023d
public loc_530252
public loc_530267
public loc_53027c
public loc_530291
public loc_5302a6
public loc_5302bb
public loc_5302d0
public loc_5302e5
public loc_5302f0
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager32GetControllerSettingTextKeyBoardE18e_ControllerAction15eControllerType:
sub esp, 8
push edi
mov edx, ecx
xor eax, eax
mov ecx, 0Ch
mov edi, offset unk_b714bc
rep stosd
mov ecx, dword ptr [esp + 014h]
stosw
mov eax, dword ptr [esp + 010h]
lea eax, [ecx + eax*4]
mov eax, dword ptr [edx + eax*8 + 0B70h]
cmp eax, 0420h
pop edi
db 0Fh,084h,0A1h,04h,00h,00h ; je 0x5302e5
test eax, eax
jl near ptr loc_52ff10
cmp eax, 0FFh
jg near ptr loc_52ff10
cmp al, 02Ah
db 088h,044h,024h,00h ; mov byte ptr [esp], al
jne short loc_52fe74
push offset aFec_ast
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52fe74:
cmp al, 020h
jne short loc_52fe8d
push offset aFec_spc
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52fe8d:
cmp al, 05Eh
jne short loc_52feb3
cmp dword ptr ds:[unk_ba67c8], 2
jne short loc_52fed9
mov byte ptr ds:[unk_b714bc], 07Ch
mov byte ptr ds:[unk_b714bd], 0
mov eax, offset unk_b714bc
add esp, 8
ret 8
loc_52feb3:
cmp al, 0B2h
jne short loc_52fed9
cmp dword ptr ds:[unk_ba67c8], 1
jne short loc_52fed9
mov byte ptr ds:[unk_b714bc], 032h
mov byte ptr ds:[unk_b714bd], 0
mov eax, offset unk_b714bc
add esp, 8
ret 8
loc_52fed9:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push ecx
call near ptr _ZN5CFont14character_codeEh
add esp, 4
test al, al
mov byte ptr ds:[unk_b714bc], al
jne short loc_52fefe
push 023h
call near ptr _ZN5CFont14character_codeEh
add esp, 4
mov byte ptr ds:[unk_b714bc], al
loc_52fefe:
mov byte ptr ds:[unk_b714bd], 0
mov eax, offset unk_b714bc
add esp, 8
ret 8
loc_52ff10:
lea ecx, [eax - 03E9h]
cmp ecx, 036h
db 0Fh,087h,0C6h,03h,00h,00h ; ja 0x5302e5
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5302f0]
dd offset loc_5302f0
loc_52ff26:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
add eax, 0FFFFFC18h
push eax
push offset aFec_fnc
jmp near ptr loc_530162
loc_52ff45:
push offset aFec_irt
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ff5a:
push offset aFec_dll
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ff6f:
push offset aFec_hme
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ff84:
push offset aFec_end
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ff99:
push offset aFec_pgu
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ffae:
push offset aFec_pgd
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ffc3:
push offset aFec_upa
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ffd8:
push offset aFec_dwa
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_52ffed:
push offset aFec_lfa
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530002:
push offset aFec_rfa
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530017:
push offset aFec_fws
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_53002c:
push offset aFecstar
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530041:
push offset aFec_pls
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530056:
push offset aFec_min
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_53006b:
push offset aFec_dot
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530080:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 1
jmp near ptr loc_53015d
loc_530096:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 2
jmp near ptr loc_53015d
loc_5300ac:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 3
jmp near ptr loc_53015d
loc_5300c2:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 4
jmp near ptr loc_53015d
loc_5300d8:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 5
jmp short loc_53015d
loc_5300eb:
push offset aFec_nlk
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530100:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 6
jmp short loc_53015d
loc_530113:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 7
jmp short loc_53015d
loc_530126:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 8
jmp short loc_53015d
loc_530139:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 9
jmp short loc_53015d
loc_53014c:
push offset unk_b7149c
push -1
push -1
push -1
push -1
push -1
push 0
loc_53015d:
push offset aFec_nmn
loc_530162:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
add esp, 020h
mov eax, offset unk_b7149c
add esp, 8
ret 8
loc_530180:
push offset aFec_etr
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530195:
push offset aFec_slk
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5301aa:
push offset aFec_psb
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5301bf:
push offset aFec_bsp
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5301d4:
push offset aFec_tab
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5301e9:
push offset aFec_clk
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5301fe:
push offset aFec_rtn
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530213:
push offset aFec_lsf
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530228:
push offset aFec_rsf
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_53023d:
push offset aFec_lct
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530252:
push offset aFec_rct
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530267:
push offset aFec_lal
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_53027c:
push offset aFec_ral
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_530291:
push offset aFec_lwd
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5302a6:
push offset aFec_rwd
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5302bb:
push offset aFec_wrc
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5302d0:
push offset aFec_sft
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 8
loc_5302e5:
xor eax, eax
add esp, 8
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5302f0:
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff26
dd offset loc_52ff45
dd offset loc_52ff5a
dd offset loc_52ff6f
dd offset loc_52ff84
dd offset loc_52ff99
dd offset loc_52ffae
dd offset loc_52ffc3
dd offset loc_52ffd8
dd offset loc_52ffed
dd offset loc_530002
dd offset loc_530017
dd offset loc_53002c
dd offset loc_530041
dd offset loc_530056
dd offset loc_53006b
dd offset loc_530080
dd offset loc_530096
dd offset loc_5300ac
dd offset loc_5300c2
dd offset loc_5300d8
dd offset loc_5300eb
dd offset loc_530100
dd offset loc_530113
dd offset loc_530126
dd offset loc_530139
dd offset loc_53014c
dd offset loc_530180
dd offset loc_530195
dd offset loc_5301aa
dd offset loc_5301bf
dd offset loc_5301d4
dd offset loc_5301e9
dd offset loc_5301fe
dd offset loc_530213
dd offset loc_530228
dd offset loc_5302d0
dd offset loc_53023d
dd offset loc_530252
dd offset loc_530267
dd offset loc_53027c
dd offset loc_530291
dd offset loc_5302a6
dd offset loc_5302bb
nop
nop
nop
nop
.text ends
end
