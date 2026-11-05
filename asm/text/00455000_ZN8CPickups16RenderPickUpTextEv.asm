.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN8CPickups11NumMessagesE:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern aD_4:byte
extern gGxtString:byte
extern gString:byte
extern sprintf:near
extern unk_858f10:byte
extern unk_978688:byte
extern unk_97869c:byte
extern unk_c17044:byte
public _ZN8CPickups16RenderPickUpTextEv
public loc_455030
public loc_455058
public loc_45505d
public loc_4550b5
public loc_4550e0
public loc_4550fe
public loc_455102
public loc_455124
public loc_455128
public loc_45519a
public loc_4551ae
public loc_4551b8
.text segment byte public use32 'CODE'
_ZN8CPickups16RenderPickUpTextEv:
mov dx, word ptr ds:[_ZN8CPickups11NumMessagesE]
sub esp, 010h
cmp dx, 1
jb near ptr loc_4551b8
push ebp
xor ebp, ebp
test dx, dx
jbe near ptr loc_4551ae
push esi
push edi
xor ecx, ecx
mov esi, offset unk_97869c
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_455030:
mov eax, dword ptr [esi]
test eax, eax
je short loc_4550b5
push eax
push offset aD_4
push offset gString
call near ptr sprintf
push offset gGxtString
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
loc_455058:
mov edi, offset gGxtString
loc_45505d:
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
mov ecx, dword ptr ds:[unk_c17044]
mov eax, 066666667h
imul ecx
sar edx, 8
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 018h], edx
add esp, 0Ch
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi - 0Ch]
fmul dword ptr ds:[unk_858f10]
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4550fe
mov ecx, dword ptr [esp + 0Ch]
fstp st(0)
mov dword ptr [esp + 010h], ecx
jmp short loc_455102
loc_4550b5:
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_4550e0
test byte ptr [esi - 4], 2
je short loc_45505d
push offset gGxtString
push 0
push 0
push 0
push 0
push 0
push eax
push edi
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
add esp, 020h
jmp near ptr loc_455058
loc_4550e0:
mov al, byte ptr [esi - 3]
test al, al
jne near ptr loc_45519a
lea eax, [ecx + ecx*8]
mov ecx, dword ptr [eax*4 + unk_978688]
mov dword ptr [esp + 0Ch], ecx
jmp near ptr loc_45519a
loc_4550fe:
fstp dword ptr [esp + 010h]
loc_455102:
fld dword ptr [esi - 010h]
fmul dword ptr ds:[unk_858f10]
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_455124
mov edx, dword ptr [esp + 0Ch]
fstp st(0)
mov dword ptr [esp + 014h], edx
jmp short loc_455128
loc_455124:
fstp dword ptr [esp + 014h]
loc_455128:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 8
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
xor edx, edx
mov dl, byte ptr [esi - 5]
add esp, 4
xor eax, eax
mov al, byte ptr [esi - 6]
xor ecx, ecx
mov cl, byte ptr [esi - 7]
push edx
xor edx, edx
mov dl, byte ptr [esi - 8]
push eax
push ecx
lea ecx, [esp + 024h]
push edx
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
push 3
call near ptr _ZN5CFont12SetFontStyleEh
mov ecx, dword ptr [esi - 018h]
mov edx, dword ptr [esi - 01Ch]
push edi
push ecx
push edx
call near ptr _ZN5CFont11PrintStringEffPc
mov dx, word ptr ds:[_ZN8CPickups11NumMessagesE]
add esp, 014h
loc_45519a:
add esi, 024h
inc ebp
movsx ecx, bp
movzx eax, dx
cmp ecx, eax
jl near ptr loc_455030
pop edi
pop esi
loc_4551ae:
mov word ptr ds:[_ZN8CPickups11NumMessagesE], 0
pop ebp
loc_4551b8:
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
