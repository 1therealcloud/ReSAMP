.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CRadar10LimitToMapEPfS0_:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern fOne:byte
extern unk_858c54:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_ba67a1:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar14ShowRadarTraceEffjhhhh
public loc_583f86
public loc_583fa9
.text segment byte public use32 'CODE'
_ZN6CRadar14ShowRadarTraceEffjhhhh:
mov al, byte ptr ds:[unk_ba67a1]
sub esp, 018h
test al, al
je short loc_583f86
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 020h]
fmul dword ptr ds:[unk_859520]
push ecx
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
call near ptr _ZN6CRadar10LimitToMapEPfS0_
add esp, 8
loc_583f86:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 1
call dword ptr [edx + 020h]
fild dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
add esp, 8
test eax, eax
jge short loc_583fa9
fadd dword ptr ds:[unk_858c54]
loc_583fa9:
fld dword ptr [esp + 020h]
mov esi, dword ptr [esp + 038h]
fsub st(0), st(1)
push esi
push 0
push 0
fst dword ptr [esp + 034h]
push 0
fsub dword ptr ds:[fOne]
lea ecx, [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 034h]
fsub st(0), st(1)
fst dword ptr [esp + 014h]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 030h]
fadd st(0), st(1)
fst dword ptr [esp + 030h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 024h]
fadd dword ptr [esp + 034h]
fst dword ptr [esp + 034h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 010h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
add esp, 8
push esi
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esp + 034h]
push eax
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 034h]
push ecx
push edx
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 010h]
push eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
