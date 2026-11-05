.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern __ftol2:near
extern _pow:near
extern fOne:byte
extern postfxQuad:byte
extern unk_86f990:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c40150:byte
extern unk_c40154:byte
extern unk_c4015c:byte
extern unk_c40160:byte
extern unk_c40164:byte
extern unk_c40168:byte
extern unk_c4016c:byte
extern unk_c40170:byte
extern unk_c40174:byte
extern unk_c40178:byte
extern unk_c4017c:byte
extern unk_c40180:byte
extern unk_c40188:byte
extern unk_c4018c:byte
extern unk_c40190:byte
extern unk_c40194:byte
extern unk_c40198:byte
extern unk_c4019c:byte
extern unk_c401a4:byte
extern unk_c401a8:byte
extern unk_c401ac:byte
extern unk_c401b0:byte
extern unk_c401b4:byte
extern unk_c401b8:byte
extern unk_c401c0:byte
extern unk_c401c4:byte
extern unk_c401c8:byte
extern unk_c401cc:byte
extern unk_c401d0:byte
extern unk_c401d4:byte
extern unk_c401dc:byte
extern unk_c401e0:byte
extern unk_c401e4:byte
extern unk_c401e8:byte
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c401f4:byte
extern unk_c401f8:byte
extern unk_c401fc:byte
extern unk_c40200:byte
extern unk_c40204:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40210:byte
extern unk_c40214:byte
extern unk_c40218:byte
extern unk_c4021c:byte
extern unk_c40220:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c4022c:byte
extern unk_c40230:byte
extern unk_c40234:byte
extern unk_c40238:byte
extern unk_c4023c:byte
extern unk_c40240:byte
extern unk_c40244:byte
extern visionRaster:byte
public _ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv
.text segment byte public use32 'CODE'
_ZN12CPostEffects34ImmediateModeFilterStuffInitializeEv:
sub esp, 8
mov eax, dword ptr ds:[_RwEngineInstance]
fld dword ptr [eax + 018h]
mov ecx, dword ptr ds:[Camera]
fst dword ptr ds:[unk_c40150]
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
fld dword ptr [ecx + 080h]
mov dword ptr ds:[visionRaster], eax
fdivr dword ptr ds:[fOne]
mov dword ptr ds:[unk_c401c8], 0
mov dword ptr ds:[unk_c401cc], 040000000h
mov dword ptr ds:[unk_c401d0], 0
mov dword ptr ds:[unk_c401d4], 040000000h
push esi
push edi
fst dword ptr ds:[unk_c40154]
fld st(1)
mov edx, dword ptr [eax + 0Ch]
mov dword ptr ds:[unk_c4015c], edx
mov eax, dword ptr [eax + 010h]
fstp dword ptr ds:[unk_c4017c]
mov dword ptr ds:[unk_c40160], eax
fst dword ptr ds:[unk_c40180]
mov eax, 0FF00C800h
fild dword ptr ds:[unk_c4015c]
mov dword ptr ds:[unk_c40174], 0
mov dword ptr ds:[unk_c40178], 0
mov dword ptr ds:[unk_c40188], 0
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr ds:[unk_c4018c], 0
mov dword ptr ds:[unk_c40194], 0
fstp dword ptr ds:[unk_c40190]
fld st(1)
mov dword ptr ds:[unk_c401a4], 040000000h
fstp dword ptr ds:[unk_c40198]
mov dword ptr ds:[unk_c401a8], 0
mov dword ptr ds:[unk_c401ac], 0
fst dword ptr ds:[unk_c4019c]
mov dword ptr ds:[unk_c401c0], 0
fild dword ptr ds:[unk_c40160]
mov dword ptr ds:[unk_c401c4], 040000000h
mov dword ptr ds:[postfxQuad], 0
mov dword ptr ds:[unk_c401dc], 0
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr ds:[unk_c401e8], eax
mov dword ptr ds:[unk_c401f4], 0
fstp dword ptr ds:[unk_c401b0]
fld st(1)
mov dword ptr ds:[unk_c401f8], 0
fstp dword ptr ds:[unk_c401b4]
mov dword ptr ds:[unk_c40204], eax
mov dword ptr ds:[unk_c40210], 0
fst dword ptr ds:[unk_c401b8]
mov dword ptr ds:[unk_c40214], 0
fld st(1)
mov dword ptr ds:[unk_c40220], eax
fstp dword ptr ds:[unk_c401e0]
mov dword ptr ds:[unk_c4022c], 0
mov dword ptr ds:[unk_c40230], 0
fst dword ptr ds:[unk_c401e4]
mov dword ptr ds:[unk_c4023c], eax
fld st(1)
mov dword ptr ds:[unk_c401ec], 0
fstp dword ptr ds:[unk_c401fc]
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c40208], 03F800000h
fst dword ptr ds:[unk_c40200]
mov dword ptr ds:[unk_c4020c], 0
fld st(1)
mov dword ptr ds:[unk_c40224], 0
fstp dword ptr ds:[unk_c40218]
mov dword ptr ds:[unk_c40228], 03F800000h
fst dword ptr ds:[unk_c4021c]
fxch st(1)
fstp dword ptr ds:[unk_c40234]
fstp dword ptr ds:[unk_c40238]
fldln2
mov dword ptr ds:[unk_c40240], 03F800000h
fld qword ptr ds:[unk_86f990]
mov dword ptr ds:[unk_c40244], 03F800000h
mov esi, dword ptr [ecx + 060h]
fyl2x
fldln2
fild dword ptr [esi + 0Ch]
fyl2x
fdiv st(0), st(1)
call near ptr __ftol2
fldln2
fild dword ptr [esi + 010h]
mov edi, eax
fyl2x
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
inc edi
mov dword ptr [esp + 8], edi
fild dword ptr [esp + 8]
sub esp, 8
mov esi, eax
fstp qword ptr [esp]
push 040000000h
push 0
call near ptr _pow
call near ptr __ftol2
inc esi
mov dword ptr [esp + 018h], esi
fild dword ptr [esp + 018h]
add esp, 8
mov dword ptr [esp + 014h], eax
fstp qword ptr [esp]
push 040000000h
push 0
call near ptr _pow
add esp, 010h
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 8], eax
pop edi
fidiv dword ptr [esp + 8]
mov dword ptr ds:[unk_c40164], 0
mov dword ptr ds:[unk_c40168], 0
pop esi
fstp dword ptr ds:[unk_c4016c]
fild dword ptr ds:[unk_c17048]
db 0DAh,074h,024h,00h ; fidiv dword ptr [esp]
fstp dword ptr ds:[unk_c40170]
add esp, 8
ret
db 090h,090h,090h
.text ends
end
