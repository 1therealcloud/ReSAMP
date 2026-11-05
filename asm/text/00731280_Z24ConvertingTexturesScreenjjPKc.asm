.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RenderFontBuffer:near
extern TheText:byte
extern _MessageLoop:near
extern _Z14DefinedState2dv:near
extern _Z19DoRWStuffEndOfFrameb:near
extern _Z21DoRWStuffStartOfFramesssssss:near
extern _ZN14CLoadingScreen12RenderSplashEv:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern fTrainPlaneLODDistance:byte
extern unk_858970:byte
extern unk_858a48:byte
extern unk_858bb0:byte
extern unk_858c54:byte
extern unk_858f98:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85a5bc:byte
extern unk_863994:byte
extern unk_86b1d0:byte
extern unk_872ad8:byte
extern unk_872ae0:byte
extern unk_872ae4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z24ConvertingTexturesScreenjjPKc
public loc_731362
public loc_731374
public loc_731519
.text segment byte public use32 'CODE'
_Z24ConvertingTexturesScreenjjPKc:
sub esp, 018h
call near ptr _MessageLoop
push 0FFh
push 0
push 0
push 0
push 0
push 0
push 0
call near ptr _Z21DoRWStuffStartOfFramesssssss
add esp, 01Ch
test al, al
je near ptr loc_731519
call near ptr _ZN5CFont12InitPerFrameEv
call near ptr _Z14DefinedState2dv
call near ptr _ZN14CLoadingScreen12RenderSplashEv
fild dword ptr ds:[unk_c17044]
push 0FFh
push 040h
fmul dword ptr ds:[unk_859520]
push 040h
fld dword ptr ds:[unk_858a48]
push 040h
lea ecx, [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_85a5bc]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr ds:[unk_872ae4]
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[unk_872ae0]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
mov ecx, dword ptr [esp + 024h]
add esp, 8
test ecx, ecx
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858a48]
fmul st(0), st(1)
fstp dword ptr [esp + 8]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_85a5bc]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 01Ch]
jge short loc_731362
fadd dword ptr ds:[unk_858c54]
loc_731362:
mov edx, dword ptr [esp + 020h]
fild dword ptr [esp + 020h]
test edx, edx
jge short loc_731374
fadd dword ptr ds:[unk_858c54]
loc_731374:
fdivp st(1), st(0)
push 0FFh
push 06Ah
push 0D9h
push 0FFh
lea ecx, [esp + 014h]
fmul dword ptr ds:[unk_85a5bc]
fadd dword ptr ds:[unk_858a48]
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fmul dword ptr ds:[unk_872ae0]
fstp dword ptr [esp + 01Ch]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
add esp, 8
push 0D2h
fmul st(0), st(1)
push 032h
push 032h
push 032h
fmul dword ptr ds:[unk_858bb0]
lea ecx, [esp + 014h]
fst dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17048]
fst dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859524]
fst dword ptr [esp + 010h]
fmul dword ptr ds:[fTrainPlaneLODDistance]
fstp dword ptr [esp + 024h]
fxch st(1)
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_863994]
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 0Ch]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17048]
add esp, 0Ch
fmul dword ptr ds:[unk_859524]
fmul qword ptr ds:[unk_86b1d0]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul qword ptr ds:[unk_872ad8]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
fild dword ptr ds:[unk_c17044]
add esp, 4
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858f98]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont8SetWrapxEf
push 1
call near ptr _ZN5CFont14SetOrientationEh
add esp, 8
push 0FFh
push 06Ah
push 0D9h
push 0FFh
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov eax, dword ptr [esp + 02Ch]
add esp, 8
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858970]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f98]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
call near ptr RenderFontBuffer
add esp, 024h
jmp near ptr _Z19DoRWStuffEndOfFrameb
loc_731519:
add esp, 018h
ret
db 090h,090h,090h
.text ends
end
