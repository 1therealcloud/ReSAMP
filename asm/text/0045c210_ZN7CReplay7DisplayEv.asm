.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN7CReplay4ModeE:byte
extern aReplay:byte
extern unk_858ce8:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_a43240:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CReplay7DisplayEv
public loc_45c338
.text segment byte public use32 'CODE'
_ZN7CReplay7DisplayEv:
push ecx
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
test al, al
je near ptr loc_45c338
mov eax, dword ptr ds:[unk_a43240]
inc eax
and eax, 0FFFFh
test al, 020h
mov dword ptr ds:[unk_a43240], eax
je near ptr loc_45c338
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
mov eax, dword ptr ds:[unk_c17044]
add eax, -014h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
add esp, 010h
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
add esp, 8
push 0C8h
push 0C8h
push 0FFh
push 0FFh
lea ecx, [esp + 010h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
add esp, 8
cmp al, 1
jne short loc_45c338
push offset aReplay
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr ds:[unk_c17048]
push eax
mov eax, 088888889h
imul ecx
add edx, ecx
mov ecx, dword ptr ds:[unk_c17044]
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 4], edx
mov eax, 066666667h
fild dword ptr [esp + 4]
imul ecx
sar edx, 2
mov ecx, edx
shr ecx, 01Fh
sub esp, 8
add edx, ecx
mov dword ptr [esp + 0Ch], edx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_45c338:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
