.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _im2DRenderLine:near
extern unk_859f50:byte
public _ZN11CTheScripts19ScriptDebugCircle2DEffffi
public loc_485cc2
public loc_485d73
public loc_485d8a
.text segment byte public use32 'CODE'
_ZN11CTheScripts19ScriptDebugCircle2DEffffi:
sub esp, 040h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
push edi
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebp, dword ptr [esp + 09Ch]
shr eax, 6
and eax, 0Fh
mov esi, ebp
mov edi, ebp
movsx edx, ax
sar esi, 018h
sar edi, 010h
mov ebx, ebp
xor ecx, ecx
sar ebx, 8
add esp, 038h
and esi, 0FFh
and edi, 0FFh
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
and ebx, 0FFh
loc_485cc2:
fild dword ptr [esp + 010h]
lea eax, [ecx + 1]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859f50]
cmp eax, ecx
mov eax, ebp
fld st(0)
fsin
fmul dword ptr [esp + 05Ch]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 018h]
fcos
fmul dword ptr [esp + 060h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859f50]
fld st(0)
fsin
fmul dword ptr [esp + 05Ch]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 034h]
fcos
fmul dword ptr [esp + 060h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 038h]
jne short loc_485d73
and eax, 0FFh
lea eax, [eax + eax*2]
cdq
and edx, 3
add eax, edx
mov ecx, eax
lea eax, [esi + esi*2]
cdq
and edx, 3
add eax, edx
sar eax, 2
sar ecx, 2
shl ecx, 8
or ecx, eax
lea eax, [edi + edi*2]
cdq
and edx, 3
add eax, edx
sar eax, 2
shl ecx, 8
or ecx, eax
lea eax, [ebx + ebx*2]
cdq
and edx, 3
add eax, edx
shl ecx, 8
sar eax, 2
or ecx, eax
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 044h], ecx
jmp short loc_485d8a
loc_485d73:
shl eax, 8
or eax, esi
shl eax, 8
or eax, edi
shl eax, 8
or eax, ebx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 044h], eax
loc_485d8a:
push 1
push 0
lea ecx, [esp + 020h]
push 2
push ecx
call near ptr _im2DRenderLine
mov ecx, dword ptr [esp + 020h]
add esp, 010h
cmp ecx, 010h
mov dword ptr [esp + 010h], ecx
jl near ptr loc_485cc2
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h
.text ends
end
