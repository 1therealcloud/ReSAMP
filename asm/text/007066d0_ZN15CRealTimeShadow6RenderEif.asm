.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera18ShadowRasterRenderEP5RwV2d:near
extern unk_858b38:byte
extern unk_858cc4:byte
extern unk_8717ac:byte
public _ZN15CRealTimeShadow6RenderEif
public loc_7066e6
public loc_706753
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow6RenderEif:
mov eax, dword ptr [esp + 4]
mov edx, eax
sub esp, 014h
and edx, 080000003h
jns short loc_7066e6
dec edx
or edx, 0FFFFFFFCh
inc edx
loc_7066e6:
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
cdq
and edx, 3
add eax, edx
fmul dword ptr ds:[unk_858cc4]
sar eax, 2
fld dword ptr ds:[unk_858b38]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr [ecx + 010h]
test al, al
fadd st(0), st(1)
fstp dword ptr [esp + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858cc4]
fld dword ptr ds:[unk_858b38]
fadd st(0), st(1)
fstp dword ptr [esp + 8]
fxch st(1)
fadd dword ptr ds:[unk_8717ac]
fstp dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_8717ac]
fstp dword ptr [esp + 010h]
je short loc_706753
lea eax, [esp + 4]
push eax
add ecx, 014h
call near ptr _ZN13CShadowCamera18ShadowRasterRenderEP5RwV2d
add esp, 014h
ret 8
loc_706753:
lea edx, [esp + 4]
push edx
add ecx, 8
call near ptr _ZN13CShadowCamera18ShadowRasterRenderEP5RwV2d
add esp, 014h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
