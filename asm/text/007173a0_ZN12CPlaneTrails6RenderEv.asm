.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlaneTrail6RenderEf:near
extern _ZN8CWeather4RainE:byte
extern _ZN8CWeather9FoggynessE:byte
extern fOne:byte
extern unk_858fc4:byte
extern unk_859aa0:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_c713a8:byte
extern unk_c716a8:byte
extern unk_c81304:byte
public _ZN12CPlaneTrails6RenderEv
public loc_7173d0
public loc_7173da
public loc_7173f9
public loc_7173fb
public loc_717412
public loc_717414
public loc_71742b
public loc_71742f
public loc_717432
public loc_717458
public loc_71745a
public loc_717468
public loc_71746b
public loc_717480
public loc_7174a0
public loc_7174b7
.text segment byte public use32 'CODE'
_ZN12CPlaneTrails6RenderEv:
sub esp, 8
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_c81304]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather9FoggynessE]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D8h,054h,024h,00h ; fcom dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_7173d0
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jmp short loc_7173da
loc_7173d0:
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
fstp st(0)
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
loc_7173da:
fld dword ptr ds:[fOne]
fsub dword ptr ds:[_ZN8CWeather4RainE]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_7173f9
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jmp short loc_7173fb
loc_7173f9:
fstp st(0)
loc_7173fb:
mov cx, word ptr ds:[unk_b7c4ca]
mov edx, dword ptr ds:[unk_b7c4cc]
cmp cx, dx
jbe short loc_717412
mov ax, cx
jmp short loc_717414
loc_717412:
mov eax, edx
loc_717414:
push esi
mov si, word ptr ds:[unk_b7c4ce]
cmp ax, si
jbe short loc_71742f
cmp cx, dx
jbe short loc_71742b
mov ax, cx
jmp short loc_717432
loc_71742b:
mov eax, edx
jmp short loc_717432
loc_71742f:
mov ax, si
loc_717432:
movzx eax, ax
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_859aa0]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
je short loc_717480
cmp cx, dx
jbe short loc_717458
mov ax, cx
jmp short loc_71745a
loc_717458:
mov eax, edx
loc_71745a:
cmp ax, si
jbe short loc_717468
cmp cx, dx
ja short loc_71746b
mov ecx, edx
jmp short loc_71746b
loc_717468:
mov cx, si
loc_71746b:
movzx ecx, cx
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_859aa0]
fstp dword ptr [esp + 4]
loc_717480:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858fc4]
fnstsw ax
test ah, 041h
jne short loc_7174b7
push edi
mov edi, dword ptr [esp + 8]
mov esi, offset unk_c713a8
jmp short loc_7174a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7174a0:
push edi
mov ecx, esi
call near ptr _ZN11CPlaneTrail6RenderEf
add esi, 0100h
cmp esi, offset unk_c716a8
jl short loc_7174a0
pop edi
loc_7174b7:
pop esi
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
