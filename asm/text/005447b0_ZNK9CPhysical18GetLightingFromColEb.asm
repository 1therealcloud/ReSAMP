.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TEST_ADD_AMBIENT_LIGHT_FRAC:byte
extern _ZN10CTimeCycle30GetAmbientRed_BeforeBrightnessEv:near
extern _ZN10CTimeCycle31GetAmbientBlue_BeforeBrightnessEv:near
extern _ZN10CTimeCycle32GetAmbientGreen_BeforeBrightnessEv:near
extern fOne:byte
extern unk_863c0c:byte
extern unk_863c10:byte
extern unk_b7c518:byte
extern unk_b7c51c:byte
extern unk_b7c520:byte
extern unk_b7c528:byte
extern unk_b7c52c:byte
extern unk_b7c530:byte
public _ZNK9CPhysical18GetLightingFromColEb
public loc_54483c
.text segment byte public use32 'CODE'
_ZNK9CPhysical18GetLightingFromColEb:
sub esp, 8
mov eax, dword ptr [ecx + 012Ch]
mov dword ptr [esp + 4], eax
call near ptr _ZN10CTimeCycle30GetAmbientRed_BeforeBrightnessEv
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
call near ptr _ZN10CTimeCycle32GetAmbientGreen_BeforeBrightnessEv
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
call near ptr _ZN10CTimeCycle31GetAmbientBlue_BeforeBrightnessEv
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
mov al, byte ptr [esp + 0Ch]
test al, al
fmul dword ptr ds:[unk_863c10]
fadd dword ptr [esp + 4]
jne short loc_54483c
fld dword ptr ds:[unk_b7c520]
fadd dword ptr ds:[unk_b7c51c]
fadd dword ptr ds:[unk_b7c518]
fmul dword ptr ds:[unk_863c0c]
fmul dword ptr ds:[TEST_ADD_AMBIENT_LIGHT_FRAC]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[TEST_ADD_AMBIENT_LIGHT_FRAC]
faddp st(1), st(0)
fmulp st(1), st(0)
fld dword ptr ds:[unk_b7c530]
fadd dword ptr ds:[unk_b7c52c]
fadd dword ptr ds:[unk_b7c528]
fmul dword ptr ds:[unk_863c0c]
fmul dword ptr ds:[TEST_ADD_AMBIENT_LIGHT_FRAC]
faddp st(1), st(0)
loc_54483c:
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
